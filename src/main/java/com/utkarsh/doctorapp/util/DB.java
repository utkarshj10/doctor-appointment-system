
package com.utkarsh.doctorapp.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public final class DB {

    private static final String DB_URL =
        System.getenv().getOrDefault(
            "DB_URL",
            "jdbc:mysql://localhost:3306/doctor_appointment_db?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=Asia/Kolkata"
        );

    private static final String DB_USER = System.getenv("DB_USER");
    private static final String DB_PASSWORD = System.getenv("DB_PASSWORD");

    private DB() {}

    public static Connection getConnection() throws SQLException {

        if (DB_USER == null || DB_PASSWORD == null) {
            throw new SQLException(
                "Please configure DB_USER and DB_PASSWORD environment variables."
            );
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new SQLException(
                "MySQL JDBC driver was not found. Check Maven dependencies.", e
            );
        }

        return DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
    }
}
