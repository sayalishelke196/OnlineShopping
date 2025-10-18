package com.model;
import java.sql.*;

public class DAO {
   /* private static final String URL = "jdbc:mysql://localhost:3306/nacs2";
    private static final String USER = "root";
    private static final String PASS = "shelke19";
*/
    public int sigUp(Data d) throws Exception {
        int i = 0;
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/nacs2", "root", "shelke19");
        PreparedStatement ps = con.prepareStatement(
            "INSERT INTO users (userId, fullName, email, password, dob, phoneno, gender) VALUES (?,?,?,?,?,?,?)"
        );
        ps.setInt(1, d.getUserId());
        ps.setString(2, d.getFullName());
        ps.setString(3, d.getEmail());
        ps.setString(4, d.getPassword());
        ps.setString(5, d.getDob());
        ps.setLong(6, d.getPhoneno());
        ps.setString(7, d.getGender());

        i = ps.executeUpdate();
        con.close();
        return i;
    }
}
