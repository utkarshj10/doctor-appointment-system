package com.utkarsh.doctorapp.dao;

import com.utkarsh.doctorapp.util.DB;
import java.sql.*;
import java.time.LocalDate;
import java.time.LocalTime;

public class SlotDAO {
    public boolean add(long doctorId, LocalDate date, LocalTime start, LocalTime end) throws SQLException {
        if(!date.isAfter(LocalDate.now()) || !end.isAfter(start)) return false;
        String sql="INSERT INTO appointment_slots(doctor_id,slot_date,start_time,end_time) SELECT ?,?,?,? FROM doctors WHERE id=? AND active=TRUE";
        try(Connection c=DB.getConnection(); PreparedStatement ps=c.prepareStatement(sql)) {
            ps.setLong(1,doctorId); ps.setDate(2,Date.valueOf(date)); ps.setTime(3,Time.valueOf(start)); ps.setTime(4,Time.valueOf(end)); ps.setLong(5,doctorId);
            return ps.executeUpdate()==1;
        }
    }
}