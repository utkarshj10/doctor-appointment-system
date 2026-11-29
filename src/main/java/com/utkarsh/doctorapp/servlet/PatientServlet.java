package com.utkarsh.doctorapp.servlet;

import com.utkarsh.doctorapp.dao.*;
import com.utkarsh.doctorapp.model.Doctor;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet(urlPatterns={"/patient","/patient/book","/patient/cancel"})
public class PatientServlet extends HttpServlet {
    private final DoctorDAO doctors=new DoctorDAO(); private final AppointmentDAO appointments=new AppointmentDAO();
    private boolean requirePatient(HttpServletRequest req,HttpServletResponse resp) throws IOException {
        HttpSession s=req.getSession(false);
        if(s==null||!"PATIENT".equals(s.getAttribute("role"))) { resp.sendRedirect(req.getContextPath()+"/login"); return false; } return true;
    }
    @Override protected void doGet(HttpServletRequest req,HttpServletResponse resp) throws ServletException,IOException {
        if(!requirePatient(req,resp)) return;
        try {
            String path=req.getServletPath();
            if(path.equals("/patient/book")) {
                long doctorId=Long.parseLong(req.getParameter("doctorId"));
                Doctor doctor=doctors.list(null).stream().filter(d->d.getId()==doctorId).findFirst().orElse(null);
                if(doctor==null) { resp.sendRedirect(req.getContextPath()+"/patient"); return; }
                req.setAttribute("doctor",doctor); req.setAttribute("slots",appointments.availableSlots(doctorId));
                req.getRequestDispatcher("/WEB-INF/views/book.jsp").forward(req,resp); return;
            }
            req.setAttribute("appointments",appointments.forPatient((Long)req.getSession().getAttribute("userId")));
            req.setAttribute("doctors",doctors.list(null));
            req.getRequestDispatcher("/WEB-INF/views/patient.jsp").forward(req,resp);
        } catch(Exception e) { getServletContext().log("Patient page error",e); resp.sendError(500,"Unable to load patient page."); }
    }
    @Override protected void doPost(HttpServletRequest req,HttpServletResponse resp) throws ServletException,IOException {
        if(!requirePatient(req,resp)) return;
        try {
            long userId=(Long)req.getSession().getAttribute("userId");
            if(req.getServletPath().equals("/patient/book")) {
                long slotId=Long.parseLong(req.getParameter("slotId"));
                boolean booked=appointments.book(userId,slotId);
                resp.sendRedirect(req.getContextPath()+"/patient?message="+(booked?"booked":"slot-unavailable")); return;
            }
            long appointmentId=Long.parseLong(req.getParameter("appointmentId"));
            boolean cancelled=appointments.cancel(appointmentId,userId);
            resp.sendRedirect(req.getContextPath()+"/patient?message="+(cancelled?"cancelled":"cancel-failed"));
        } catch(Exception e) { getServletContext().log("Patient action error",e); resp.sendRedirect(req.getContextPath()+"/patient?message=error"); }
    }
}