package com.mobilemoney.controller;

import com.mobilemoney.dao.ClientDAO;
import com.mobilemoney.dao.OperationDAO;
import com.mobilemoney.model.Client;
import com.mobilemoney.model.Envoi;
import com.mobilemoney.model.Retrait;
import com.mobilemoney.util.EmailUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;

/**
 * Servlet gérant les transactions (Envoi et Retrait)
 * Compatible avec Jakarta EE 10+ (Tomcat 11)
 */
@WebServlet("/transactions")
public class TransactionServlet extends HttpServlet {
    private OperationDAO opDAO = new OperationDAO();
    private ClientDAO clientDAO = new ClientDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Configuration de l'encodage pour éviter les problèmes de caractères spéciaux
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        String action = request.getParameter("action");
        try {
            if ("envoiForm".equals(action)) {
                // Chargement de la liste des clients pour le formulaire d'envoi
                request.setAttribute("clients", clientDAO.getAllClients());
                request.getRequestDispatcher("envoi-form.jsp").forward(request, response);
            } else if ("retraitForm".equals(action)) {
                // Chargement de la liste des clients pour le formulaire de retrait
                request.setAttribute("clients", clientDAO.getAllClients());
                request.getRequestDispatcher("retrait-form.jsp").forward(request, response);
            }
        } catch (SQLException e) {
            throw new ServletException("Erreur lors de la récupération des clients", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Configuration de l'encodage
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        String action = request.getParameter("action");
        try {
            if ("doEnvoi".equals(action)) {
                doEnvoi(request, response);
            } else if ("doRetrait".equals(action)) {
                doRetrait(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace(); // Log l'erreur pour le debug serveur
            // En cas d'erreur, on prépare le retour vers le formulaire approprié
            request.setAttribute("error", e.getMessage());
            try {
                request.setAttribute("clients", clientDAO.getAllClients());
                String actionParam = request.getParameter("action");
                String jsp = "doEnvoi".equals(actionParam) ? "envoi-form.jsp" : "retrait-form.jsp";
                request.getRequestDispatcher(jsp).forward(request, response);
            } catch (Exception ex) {
                // Si même le forward échoue, on affiche une erreur générique
                response.getWriter().println("<h1>Erreur Critique</h1><p>" + e.getMessage() + "</p>");
            }
        }
    }

    /**
     * Traite une opération d'envoi d'argent
     */
    private void doEnvoi(HttpServletRequest request, HttpServletResponse response) throws Exception {
        String senderNum = request.getParameter("sender");
        String receiverNum = request.getParameter("receiver");
        String amountStr = request.getParameter("amount");
        String reason = request.getParameter("reason");
        boolean payerFees = "on".equals(request.getParameter("payerFees"));

        if (amountStr == null || amountStr.isEmpty()) throw new Exception("Le montant est obligatoire");
        int amount = Integer.parseInt(amountStr);

        // Validation : Un client ne peut pas s'envoyer de l'argent à lui-même
        if (senderNum.equals(receiverNum)) {
            throw new Exception("Opération impossible : l'envoyeur et le récepteur sont identiques");
        }

        // Vérification du solde de l'envoyeur
        Client senderClient = clientDAO.getClientByNum(senderNum);
        if (senderClient.getSolde() < amount) {
            throw new Exception("Opération impossible : solde insuffisant (" + senderClient.getSolde() + " Ar restants)");
        }

        Envoi envoi = new Envoi();
        envoi.setNumEnvoyeur(senderNum);
        envoi.setNumRecepteur(receiverNum);
        envoi.setMontant(amount);
        envoi.setRaison(reason);
        envoi.setPayer_frais_retrait(payerFees);

        // Enregistrement de l'envoi dans la base de données
        opDAO.logEnvoi(envoi);

        // Envoi des notifications Email après succès
        Client receiverClient = clientDAO.getClientByNum(receiverNum);

        if (senderClient.getMail() != null && !senderClient.getMail().isEmpty()) {
            EmailUtil.sendEmail(senderClient.getMail(), "Mvola - Transfert réussi", 
                "Bonjour " + senderClient.getNom() + ", vous avez bien envoyé " + amount + " Ar à " + receiverClient.getNom() + ".\nMotif : " + reason);
        }
        if (receiverClient.getMail() != null && !receiverClient.getMail().isEmpty()) {
            EmailUtil.sendEmail(receiverClient.getMail(), "Mvola - Argent reçu", 
                "Bonjour " + receiverClient.getNom() + ", vous avez reçu un transfert de " + amount + " Ar de " + senderClient.getNom() + ".\nMotif : " + reason);
        }

        // encode le message pour qu'il devienne "Envoi+de+XXXX+Ar+r%C3%A9ussi"
        String message = "Envoi de " + amount + " Ar réussi";
        String messageCode = java.net.URLEncoder.encode(message, java.nio.charset.StandardCharsets.UTF_8);

        response.sendRedirect("dashboard?msg=" + messageCode);
    }

    /**
     * Traite une opération de retrait d'espèces
     */
    private void doRetrait(HttpServletRequest request, HttpServletResponse response) throws Exception {
        String numtel = request.getParameter("numtel");
        String amountStr = request.getParameter("amount");

        if (amountStr == null || amountStr.isEmpty()) throw new Exception("Le montant est obligatoire");
        int amount = Integer.parseInt(amountStr);

        // Vérification du solde avant le retrait
        Client client = clientDAO.getClientByNum(numtel);
        if (client == null) throw new Exception("Client non trouvé");

        if (client.getSolde() < amount) {
            throw new Exception("Retrait refusé : solde insuffisant. Votre solde actuel est de " + client.getSolde() + " Ar.");
        }

        Retrait r = new Retrait();
        r.setNumtel(numtel);
        r.setMontant(amount);

        // Enregistrement du retrait
        opDAO.logRetrait(r);

        // encode le message pour qu'il devienne "Retrait+de+XXXX+Ar+valid%C3%A9"
        String message = "Retrait de " + amount + " Ar validé";
        String messageCode = java.net.URLEncoder.encode(message, java.nio.charset.StandardCharsets.UTF_8);

        response.sendRedirect("dashboard?msg=" + messageCode);
    }
}

