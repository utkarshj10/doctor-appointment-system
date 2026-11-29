package com.utkarsh.doctorapp.servlet;

import com.utkarsh.doctorapp.dao.UserDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet(urlPatterns={"/login","/register","/logout"})
public class AuthServlet extends HttpServlet {
    private final UserDAO users=new UserDAO();
    @Override protected void doGet(HttpServletRequest req,HttpServletResponse resp) throws ServletException,IOException {
        String path=req.getServletPath();
        if(path.equals("/logout")) { HttpSession s=req.getSession(false); if(s!=null)s.invalidate(); resp.sendRedirect(req.getContextPath()+"/"); return; }
        req.getRequestDispatcher("/WEB-INF/views/"+(path.equals("/register")?"register.jsp":"login.jsp")).forward(req,resp);
    }
    @Override protected void doPost(HttpServletRequest req,HttpServletResponse resp) throws ServletException,IOException {
        req.setCharacterEncoding("UTF-8"); String path=req.getServletPath();
        try {
            if(path.equals("/register")) {
                String name=req.getParameter("fullName"), email=req.getParameter("email"), password=req.getParameter("password"), confirm=req.getParameter("confirmPassword");
                if(name==null||name.trim().length()<2||email==null||!email.matches("^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$")||password==null||password.length()<8||!password.equals(confirm)) {
                    req.setAttribute("error","Enter a valid name and email. Passwords must be at least 8 characters and match.");
                    req.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(req,resp); return;
                }
                users.register(name,email,password);
                resp.sendRedirect(req.getContextPath()+"/login?registered=1"); return;
            }
            String email=req.getParameter("email"), password=req.getParameter("password");
            UserDAO.User user=users.login(email==null?"":email,password==null?"":password);
            if(user==null) {
                req.setAttribute("error","Email or password is incorrect.");
                req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req,resp); return;
            }
            HttpSession session=req.getSession(true); session.setAttribute("userId",user.id()); session.setAttribute("userName",user.name()); session.setAttribute("userEmail",user.email()); session.setAttribute("role",user.role());
            resp.sendRedirect(req.getContextPath()+(user.role().equals("ADMIN")?"/admin":"/patient"));
        } catch(SQLException ex) {
            getServletContext().log("Authentication error",ex);
            req.setAttribute("error",ex.getErrorCode()==1062?"An account with this email already exists.":"Database error. Check the database settings and try again.");
            req.getRequestDispatcher("/WEB-INF/views/"+(path.equals("/register")?"register.jsp":"login.jsp")).forward(req,resp);
        }
    }
}