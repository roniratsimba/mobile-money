package com.mobilemoney.controller;

import com.mobilemoney.dao.ClientDAO;
import com.mobilemoney.dao.OperationDAO;
import com.mobilemoney.model.Client;
import com.mobilemoney.model.Envoi;
import com.mobilemoney.util.PDFGenerator;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

/**
 * Servlet gérant les rapports et exports (Revenu, PDF, Recherche)
 */
@WebServlet("/reports")
public class ReportServlet extends HttpServlet {
    private OperationDAO opDAO = new OperationDAO();
    private ClientDAO clientDAO = new ClientDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Encodage
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        String action = request.getParameter("action");
        try {
            if ("revenue".equals(action)) {
                showRevenue(request, response);
            } else if ("releveForm".equals(action)) {
                // Formulaire de génération de relevé PDF
                request.setAttribute("clients", clientDAO.getAllClients());
                request.getRequestDispatcher("releve-form.jsp").forward(request, response);
            } else if ("searchOperation".equals(action)) {
                // Recherche d'opérations par date
                searchOperation(request, response);
            }
        } catch (SQLException e) {
            throw new ServletException("Erreur de génération de rapport", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Encodage
        request.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");
        if ("generatePDF".equals(action)) {
            generatePDF(request, response);
        }
    }

    private void showRevenue(HttpServletRequest request, HttpServletResponse response) throws SQLException, ServletException, IOException {
        long total = opDAO.getTotalRevenue();
        request.setAttribute("totalRevenue", total);
        request.getRequestDispatcher("revenue.jsp").forward(request, response);
    }

    private void searchOperation(HttpServletRequest request, HttpServletResponse response) throws SQLException, ServletException, IOException {
        String date = request.getParameter("date");
        List<Envoi> envois = opDAO.searchEnvoisByDate(date);
        List<com.mobilemoney.model.Retrait> retraits = opDAO.searchRetraitsByDate(date);
        
        // On fusionne les deux listes pour l'affichage (type générique List<Object> pour le JSP)
        java.util.List<Object> allOps = new java.util.ArrayList<>();
        allOps.addAll(envois);
        allOps.addAll(retraits);
        
        request.setAttribute("opList", allOps);
        request.setAttribute("searchDate", date);
        request.getRequestDispatcher("search-op.jsp").forward(request, response);
    }

    /**
     * Génère et télécharge le relevé client au format PDF
     */
    private void generatePDF(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String numtel = request.getParameter("numtel");
        String month = request.getParameter("month");
        String year = request.getParameter("year");

        try {
            Client client = clientDAO.getClientByNum(numtel);
            if (client == null) throw new SQLException("Client non trouvé");
            
            ResultSet rs = opDAO.getClientOperationsMonth(numtel, month, year);
            byte[] pdf = PDFGenerator.generateReleve(client, rs, getMonthName(month), year);

            // Configuration de la réponse pour le téléchargement du fichier
            response.setContentType("application/pdf");
            response.setHeader("Content-Disposition", "attachment; filename=Releve_" + numtel + "_" + month + ".pdf");
            response.getOutputStream().write(pdf);
        } catch (SQLException e) {
            throw new ServletException("Erreur SQL lors de la génération PDF", e);
        }
    }

    private String getMonthName(String m) {
        String[] months = {"", "Janvier", "Février", "Mars", "Avril", "Mai", "Juin", "Juillet", "Août", "Septembre", "Octobre", "Novembre", "Décembre"};
        try {
            return months[Integer.parseInt(m)];
        } catch (Exception e) {
            return "Inconnu";
        }
    }
}

