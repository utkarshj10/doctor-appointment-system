package com.utkarsh.doctorapp.dao;

import com.utkarsh.doctorapp.model.Appointment;
import com.utkarsh.doctorapp.util.DB;
import java.sql.*;
import java.util.*;

public class AppointmentDAO {
    private static final String SELECT = "SELECT a.id,a.patient_id,a.doctor_id,a.slot_id,a.status,a.booked_at,"+
        "u.full_name patient_name,u.email patient_email,d.full_name doctor_name,d.specialization,d.consultation_fee,"+
        "s.slot_date,s.start_time,s.end_time FROM appointments a JOIN users u ON a.patient_id=u.id "+
        "JOIN doctors d ON a.doctor_id=d.id JOIN appointment_slots s ON a.slot_id=s.id ";

    public List<Appointment> forPatient(long patientId) throws SQLException {
        return query(SELECT+"WHERE a.patient_id=? ORDER BY s.slot_date DESC,s.start_time DESC",patientId);
    }
    public List<Appointment> all() throws SQLException {
        return query(SELECT+"ORDER BY s.slot_date DESC,s.start_time DESC");
    }
    private List<Appointment> query(String sql,Object... params) throws SQLException {
        List<Appointment> list=new ArrayList<>();
        try(Connection c=DB.getConnection(); PreparedStatement ps=c.prepareStatement(sql)) {
            for(int i=0;i<params.length;i++) ps.setObject(i+1,params[i]);
            try(ResultSet rs=ps.executeQuery()) {
                while(rs.next()) {
                    Appointment a=new Appointment();
                    a.setId(rs.getLong("id")); a.setPatientId(rs.getLong("patient_id")); a.setDoctorId(rs.getLong("doctor_id")); a.setSlotId(rs.getLong("slot_id"));
                    a.setStatus(rs.getString("status")); a.setBookedAt(rs.getTimestamp("booked_at")); a.setPatientName(rs.getString("patient_name")); a.setPatientEmail(rs.getString("patient_email"));
                    a.setDoctorName(rs.getString("doctor_name")); a.setSpecialization(rs.getString("specialization")); a.setFee(rs.getBigDecimal("consultation_fee"));
                    a.setSlotDate(rs.getDate("slot_date")); a.setStartTime(rs.getTime("start_time")); a.setEndTime(rs.getTime("end_time")); list.add(a);
                }
            }
        }
        return list;
    }

    public List<Map<String,Object>> availableSlots(long doctorId) throws SQLException {
        List<Map<String,Object>> list=new ArrayList<>();
        String sql="SELECT s.id,s.slot_date,s.start_time,s.end_time FROM appointment_slots s JOIN doctors d ON d.id=s.doctor_id "+
          "WHERE s.doctor_id=? AND s.is_active=TRUE AND d.active=TRUE AND TIMESTAMP(s.slot_date,s.start_time)>NOW() "+
          "AND NOT EXISTS(SELECT 1 FROM appointments a WHERE a.slot_id=s.id AND a.status<>'CANCELLED') ORDER BY s.slot_date,s.start_time";
        try(Connection c=DB.getConnection(); PreparedStatement ps=c.prepareStatement(sql)) {
            ps.setLong(1,doctorId); try(ResultSet rs=ps.executeQuery()) { while(rs.next()) {
                Map<String,Object> row=new HashMap<>(); row.put("id",rs.getLong("id")); row.put("date",rs.getDate("slot_date")); row.put("start",rs.getTime("start_time")); row.put("end",rs.getTime("end_time")); list.add(row);
            }}
        }
        return list;
    }

    public boolean book(long patientId,long slotId) throws SQLException {
        String slotSql="SELECT doctor_id FROM appointment_slots WHERE id=? AND is_active=TRUE AND TIMESTAMP(slot_date,start_time)>NOW() FOR UPDATE";
        try(Connection c=DB.getConnection()) {
            c.setAutoCommit(false);
            try {
                long doctorId;
                try(PreparedStatement ps=c.prepareStatement(slotSql)) {
                    ps.setLong(1,slotId); try(ResultSet rs=ps.executeQuery()) { if(!rs.next()) { c.rollback(); return false; } doctorId=rs.getLong(1); }
                }
                try(PreparedStatement ps=c.prepareStatement("SELECT id FROM appointments WHERE slot_id=? AND status<>'CANCELLED' FOR UPDATE")) {
                    ps.setLong(1,slotId); try(ResultSet rs=ps.executeQuery()) { if(rs.next()) { c.rollback(); return false; } }
                }
                try(PreparedStatement ps=c.prepareStatement("INSERT INTO appointments(patient_id,doctor_id,slot_id,status) VALUES(?,?,?,'CONFIRMED')")) {
                    ps.setLong(1,patientId); ps.setLong(2,doctorId); ps.setLong(3,slotId); ps.executeUpdate();
                }
                c.commit(); return true;
            } catch(SQLException ex) { c.rollback(); if(ex.getErrorCode()==1062) return false; throw ex; }
            finally { c.setAutoCommit(true); }
        }
    }

    public boolean cancel(long appointmentId,long patientId) throws SQLException {
        try(Connection c=DB.getConnection(); PreparedStatement ps=c.prepareStatement("UPDATE appointments SET status='CANCELLED' WHERE id=? AND patient_id=? AND status='CONFIRMED' AND (SELECT slot_date FROM appointment_slots WHERE id=slot_id)>=CURDATE()")) {
            ps.setLong(1,appointmentId); ps.setLong(2,patientId); return ps.executeUpdate()==1;
        }
    }
    public boolean updateStatus(long id,String status) throws SQLException {
        if(!List.of("CONFIRMED","CANCELLED","COMPLETED").contains(status)) return false;
        try(Connection c=DB.getConnection(); PreparedStatement ps=c.prepareStatement("UPDATE appointments SET status=? WHERE id=?")) {
            ps.setString(1,status); ps.setLong(2,id); return ps.executeUpdate()==1;
        }
    }
    public int count(String condition) throws SQLException {
        String sql="SELECT COUNT(*) FROM appointments "+condition;
        try(Connection c=DB.getConnection(); Statement st=c.createStatement(); ResultSet rs=st.executeQuery(sql)) { rs.next(); return rs.getInt(1); }
    }
}