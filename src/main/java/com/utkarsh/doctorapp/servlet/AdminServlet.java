package com.utkarsh.doctorapp.servlet;

import com.utkarsh.doctorapp.dao.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.SQLException;
import java.time.LocalDate;
import java.time.LocalTime;

@WebServlet(urlPatterns={"/admin","/admin/doctors/add","/admin/doctors/toggle","/admin/slots/add","/admin/appointments/status"})
public class AdminServlet extends HttpServlet {
    private final DoctorDAO doctors=new DoctorDAO(); private final AppointmentDAO appointments=new AppointmentDAO(); private final SlotDAO slots=new SlotDAO();
    private boolean requireAdmin(HttpServletRequest req,HttpServletResponse resp) throws IOException {
        HttpSession s=req.getSession(false);
        if(s==null||!"ADMIN".equals(s.getAttribute("role"))) { resp.sendRedirect(req.getContextPath()+"/login"); return false; } return true;
    }
    @Override protected void doGet(HttpServletRequest req,HttpServletResponse resp) throws ServletException,IOException {
        if(!requireAdmin(req,resp)) return;
        try {
            req.setAttribute("doctors",doctors.all()); req.setAttribute("appointments",appointments.all());
            req.setAttribute("doctorCount",doctors.all().stream().filter(d->d.isActive()).count());
            req.setAttribute("appointmentCount",appointments.count(""));
            req.setAttribute("pendingCount",appointments.count("WHERE status='CONFIRMED'"));
            req.getRequestDispatcher("/WEB-INF/views/admin.jsp").forward(req,resp);
        } catch(SQLException e) { getServletContext().log("Admin dashboard error",e); resp.sendError(500,"Unable to load admin dashboard. Check database setup."); }
    }
    @Override protected void doPost(HttpServletRequest req,HttpServletResponse resp) throws ServletException,IOException {
        if(!requireAdmin(req,resp)) return;
        String path=req.getServletPath(); String message="error";
        try {
            if(path.equals("/admin/doctors/add")) {
                String name=req.getParameter("fullName"), spec=req.getParameter("specialization"), qualification=req.getParameter("qualification"), bio=req.getParameter("bio");
                BigDecimal fee=new BigDecimal(req.getParameter("fee"));
                if(name!=null&&name.trim().length()>2&&spec!=null&&!spec.isBlank()&&qualification!=null&&!qualification.isBlank()&&fee.signum()>=0) {
                    doctors.add(name.trim(),spec.trim(),qualification.trim(),fee,bio==null?"":bio.trim()); message="doctor-added";
                }
            } else if(path.equals("/admin/doctors/toggle")) {
                long id=Long.parseLong(req.getParameter("doctorId")); boolean active=Boolean.parseBoolean(req.getParameter("active"));
                if(doctors.setActive(id,active)) message="doctor-updated";
            } else if(path.equals("/admin/slots/add")) {
                long doctorId=Long.parseLong(req.getParameter("doctorId"));
                LocalDate date=LocalDate.parse(req.getParameter("slotDate")); LocalTime start=LocalTime.parse(req.getParameter("startTime")); LocalTime end=LocalTime.parse(req.getParameter("endTime"));
                if(slots.add(doctorId,date,start,end)) message="slot-added";
            } else if(path.equals("/admin/appointments/status")) {
                long id=Long.parseLong(req.getParameter("appointmentId")); String status=req.getParameter("status");
                if(appointments.updateStatus(id,status)) message="status-updated";
            }
        } catch(Exception e) { getServletContext().log("Admin action error",e); message="error"; }
        resp.sendRedirect(req.getContextPath()+"/admin?message="+message);
    }
}