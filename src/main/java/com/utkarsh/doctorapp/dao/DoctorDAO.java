package com.utkarsh.doctorapp.dao;

import com.utkarsh.doctorapp.model.Doctor;
import com.utkarsh.doctorapp.util.DB;
import java.sql.*;
import java.util.*;

public class DoctorDAO {
    public List<Doctor> list(String specialization) throws SQLException {
        List<Doctor> list=new ArrayList<>();
        String sql="SELECT id,full_name,specialization,qualification,consultation_fee,bio FROM doctors WHERE active=TRUE"
                + ((specialization!=null && !specialization.isBlank()) ? " AND specialization=?" : "")
                + " ORDER BY full_name";
        try(Connection c=DB.getConnection(); PreparedStatement ps=c.prepareStatement(sql)) {
            if(specialization!=null && !specialization.isBlank()) ps.setString(1,specialization);
            try(ResultSet rs=ps.executeQuery()) {
                while(rs.next()) list.add(new Doctor(rs.getLong("id"),rs.getString("full_name"),rs.getString("specialization"),
                        rs.getString("qualification"),rs.getBigDecimal("consultation_fee"),rs.getString("bio")));
            }
        }
        return list;
    }
    public List<String> specializations() throws SQLException {
        List<String> out=new ArrayList<>();
        try(Connection c=DB.getConnection(); PreparedStatement ps=c.prepareStatement("SELECT DISTINCT specialization FROM doctors WHERE active=TRUE ORDER BY specialization");
            ResultSet rs=ps.executeQuery()) { while(rs.next()) out.add(rs.getString(1)); }
        return out;
    }
    public boolean add(String name,String spec,String qualification,java.math.BigDecimal fee,String bio) throws SQLException {
        try(Connection c=DB.getConnection(); PreparedStatement ps=c.prepareStatement("INSERT INTO doctors(full_name,specialization,qualification,consultation_fee,bio) VALUES(?,?,?,?,?)")) {
            ps.setString(1,name); ps.setString(2,spec); ps.setString(3,qualification); ps.setBigDecimal(4,fee); ps.setString(5,bio); return ps.executeUpdate()==1;
        }
    }
    public boolean setActive(long id,boolean active) throws SQLException {
        try(Connection c=DB.getConnection(); PreparedStatement ps=c.prepareStatement("UPDATE doctors SET active=? WHERE id=?")) {
            ps.setBoolean(1,active); ps.setLong(2,id); return ps.executeUpdate()==1;
        }
    }
    public List<Doctor> all() throws SQLException {
        List<Doctor> list=new ArrayList<>();
        try(Connection c=DB.getConnection(); PreparedStatement ps=c.prepareStatement("SELECT id,full_name,specialization,qualification,consultation_fee,bio,active FROM doctors ORDER BY active DESC,full_name");
            ResultSet rs=ps.executeQuery()) {
            while(rs.next()) list.add(new Doctor(rs.getLong("id"),rs.getString("full_name"),rs.getString("specialization"),rs.getString("qualification"),rs.getBigDecimal("consultation_fee"),rs.getString("bio"),rs.getBoolean("active")));
        }
        return list;
    }
}