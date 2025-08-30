/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package DataBaseConn;

/**
 *
 * @author abhi
 */
import java.sql.*;

public class dbConnection {
    static private  final  String User="root";
    static private final String Password="Abhi@1234";
    static private final String Url="jdbc:mysql://localhost:3306/Bank";
    public static Connection getConnection() throws SQLException
    {
        try {
            // Load MySQL JDBC Driver
            Class.forName("com.mysql.cj.jdbc.Driver");

            // Connect to DB
            return DriverManager.getConnection(Url, User, Password);
        } catch (ClassNotFoundException e) {
            System.out.println("MySQL JDBC Driver not found!");
            e.printStackTrace();
            return null;
        } catch (SQLException e) {
            System.out.println("Database connection failed!");
            e.printStackTrace();
            return null;
        }
    
    }
}
