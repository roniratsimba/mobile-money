package com.mobilemoney.controller;

import com.mobilemoney.dao.FraisDAO;
import com.mobilemoney.model.FraisEnvoi;
import com.mobilemoney.model.FraisRecep;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;

/**
 * Servlet gérant la configuration des frais de transaction
 */
@WebServlet("/fees")
public class FeesServlet extends HttpServlet {
    private FraisDAO fraisDAO = new FraisDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Encodage
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        try {
            // Chargement des grilles tarifaires
            request.setAttribute("fraisEnvoi", fraisDAO.getAllFraisEnvoi());
            request.setAttribute("fraisRecep", fraisDAO.getAllFraisRecep());
            request.getRequestDispatcher("fees.jsp").forward(request, response);
        } catch (SQLException e) {
            throw new ServletException("Impossible de charger les frais", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Encodage
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        String type = request.getParameter("type");
        try {
            if ("updateEnvoi".equals(type)) {
                // Mise à jour de la grille d'envoi
                FraisEnvoi f = new FraisEnvoi();
                f.setIdEnv(Integer.parseInt(request.getParameter("id")));
                f.setMontant1(Integer.parseInt(request.getParameter("m1")));
                f.setMontant2(Integer.parseInt(request.getParameter("m2")));
                f.setFrais_env(Integer.parseInt(request.getParameter("frais")));
                fraisDAO.updateFraisEnvoi(f);
            } else if ("updateRecep".equals(type)) {
                // Mise à jour de la grille de retrait
                FraisRecep f = new FraisRecep();
                f.setIdRec(Integer.parseInt(request.getParameter("id")));
                f.setMontant1(Integer.parseInt(request.getParameter("m1")));
                f.setMontant2(Integer.parseInt(request.getParameter("m2")));
                f.setFrais_rec(Integer.parseInt(request.getParameter("frais")));
                fraisDAO.updateFraisRecep(f);
            }
            response.sendRedirect("fees?msg=Tarifs mis à jour");
        } catch (SQLException e) {
            throw new ServletException("Erreur de mise à jour des frais", e);
        }
    }
}

