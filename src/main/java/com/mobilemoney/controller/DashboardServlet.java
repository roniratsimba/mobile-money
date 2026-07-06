package com.mobilemoney.controller;

import com.mobilemoney.dao.ClientDAO;
import com.mobilemoney.dao.OperationDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;

/**
 * Servlet pour le Dashboard principal
 */
@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {
    private ClientDAO clientDAO = new ClientDAO();
    private OperationDAO opDAO = new OperationDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Encodage UTF-8
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        try {
            // Récupération des statistiques pour le dashboard
            int totalClients = clientDAO.getCountClients();
            long totalBalances = clientDAO.getSumBalances();
            int todayOps = opDAO.getTodayOperationsCount();
            long todayRevenue = opDAO.getTodayRevenue();
            long totalProfit = opDAO.getTotalRevenue();

            // Injection des données dans la requête
            request.setAttribute("totalClients", totalClients);
            request.setAttribute("totalBalances", totalBalances);
            request.setAttribute("todayOps", todayOps);
            request.setAttribute("todayRevenue", todayRevenue);
            request.setAttribute("totalProfit", totalProfit);
            
            // Passer le message s'il existe
            if (request.getParameter("msg") != null) {
                request.setAttribute("msg", request.getParameter("msg"));
            }

            // Redirection vers index.jsp qui servira de vue
            request.getRequestDispatcher("index.jsp").forward(request, response);
        } catch (SQLException e) {
            throw new ServletException("Erreur lors de la génération du dashboard", e);
        }
    }
}
