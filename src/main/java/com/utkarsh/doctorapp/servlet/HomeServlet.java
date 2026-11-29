package com.utkarsh.doctorapp.servlet;

import com.utkarsh.doctorapp.dao.DoctorDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;

/** Handles requests for the CarePoint application root only. */
@WebServlet(urlPatterns = {""})
public class HomeServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        try {
            request.setAttribute("doctors", new DoctorDAO().list(null));
        } catch (SQLException exception) {
            getServletContext().log("Could not load doctors", exception);
            request.setAttribute(
                    "error",
                    "Unable to load doctors. Please check the database setup.");
        }

        request.getRequestDispatcher("/WEB-INF/views/home.jsp").forward(request, response);
    }
}
