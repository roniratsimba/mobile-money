package com.mobilemoney.controller;

import com.mobilemoney.dao.ClientDAO;
import com.mobilemoney.model.Client;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

/**
 * Servlet gérant le répertoire des clients
 */
@WebServlet("/clients")
public class ClientServlet extends HttpServlet {
    private ClientDAO clientDAO = new ClientDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Encodage UTF-8 obligatoire pour les noms avec accents
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        String action = request.getParameter("action");
        try {
            if (action == null || action.equals("list")) {
                listClients(request, response);
            } else if (action.equals("delete")) {
                deleteClient(request, response);
            } else if (action.equals("edit")) {
                showEditForm(request, response);
            }
        } catch (SQLException e) {
            throw new ServletException("Erreur lors de l'accès aux données clients", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Encodage UTF-8 pour les formulaires
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        String action = request.getParameter("action");
        try {
            if ("add".equals(action)) {
                insertClient(request, response);
            } else if ("update".equals(action)) {
                updateClient(request, response);
            } else if ("search".equals(action)) {
                searchClients(request, response);
            }
        } catch (SQLException e) {
            request.setAttribute("error", e.getMessage());
            // En cas d'erreur, on prépare le retour vers le formulaire approprié ou la liste
            try {
                if ("add".equals(action)) {
                    request.getRequestDispatcher("client-form.jsp").forward(request, response);
                } else if ("update".equals(action)) {
                    showEditForm(request, response);
                } else {
                    doGet(request, response);
                }
            } catch (SQLException ex) {
                throw new ServletException(ex);
            }
        }
    }

    private void listClients(HttpServletRequest request, HttpServletResponse response) throws SQLException, ServletException, IOException {
        List<Client> listClients = clientDAO.getAllClients();
        request.setAttribute("listClients", listClients);
        request.getRequestDispatcher("clients.jsp").forward(request, response);
    }

    private void searchClients(HttpServletRequest request, HttpServletResponse response) throws SQLException, ServletException, IOException {
        String keyword = request.getParameter("keyword");
        List<Client> searchResult = clientDAO.searchClients(keyword);
        request.setAttribute("listClients", searchResult);
        request.setAttribute("keyword", keyword);
        request.getRequestDispatcher("clients.jsp").forward(request, response);
    }

    private void insertClient(HttpServletRequest request, HttpServletResponse response) throws SQLException, IOException, ServletException {
        String numtel = request.getParameter("numtel");
        
        // Validation stricte du numéro Mvola
        if (!numtel.matches("^(034|038)[0-9]{7}$")) {
            throw new SQLException("Format de numéro invalide (doit contenir 10 chiffres et commencer par 034 ou 038)");
        }

        if (clientDAO.getClientByNum(numtel) != null) {
            throw new SQLException("Erreur : Ce numéro est déjà utilisé par un autre client");
        }

        String nom = request.getParameter("nom");
        String sexe = request.getParameter("sexe");
        int age = Integer.parseInt(request.getParameter("age"));
        int solde = Integer.parseInt(request.getParameter("solde"));
        String mail = request.getParameter("mail");

        Client newClient = new Client(numtel, nom, sexe, age, solde, mail);
        clientDAO.addClient(newClient);
        response.sendRedirect("clients");
    }

    private void updateClient(HttpServletRequest request, HttpServletResponse response) throws SQLException, IOException {
        String numtel = request.getParameter("numtel");
        String nom = request.getParameter("nom");
        String sexe = request.getParameter("sexe");
        int age = Integer.parseInt(request.getParameter("age"));
        int solde = Integer.parseInt(request.getParameter("solde"));
        String mail = request.getParameter("mail");

        Client client = new Client(numtel, nom, sexe, age, solde, mail);
        clientDAO.updateClient(client);
        response.sendRedirect("clients");
    }

    private void deleteClient(HttpServletRequest request, HttpServletResponse response) throws SQLException, IOException {
        String numtel = request.getParameter("numtel");
        clientDAO.deleteClient(numtel);
        response.sendRedirect("clients");
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response) throws SQLException, ServletException, IOException {
        String numtel = request.getParameter("numtel");
        Client existingClient = clientDAO.getClientByNum(numtel);
        request.setAttribute("client", existingClient);
        request.getRequestDispatcher("client-form.jsp").forward(request, response);
    }
}

