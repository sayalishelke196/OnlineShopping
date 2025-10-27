package com.model;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.Vector;

import javax.sql.rowset.JdbcRowSet;
import javax.sql.rowset.RowSetFactory;
import javax.sql.rowset.RowSetProvider;

import com.model.Cart;

public class DAO {
  
	private static final String URL = "jdbc:mysql://localhost:3306/nacs2";
    private static final String USER = "root";
    private static final String PASS = "shelke19";
	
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
    
 public boolean validateUser(int userId, String password) throws Exception {
     boolean isValid = false;

     Class.forName("com.mysql.cj.jdbc.Driver"); 
     
     
     try (Connection con = DriverManager.getConnection(URL, USER, PASS);
          PreparedStatement ps = con.prepareStatement(
              "SELECT userId FROM users WHERE userId = ? AND password = ?" 
          )) {
         
         ps.setInt(1, userId); 
         ps.setString(2, password);
         
         try (ResultSet rs = ps.executeQuery()) {
             isValid = rs.next(); 
         }
     }
    
     return isValid; 
 }
 public boolean verifyUserAndEmail(int userId, String email) throws Exception {
	  boolean isVerified = false;
	  Class.forName("com.mysql.cj.jdbc.Driver");
	  try (Connection con = DriverManager.getConnection(URL, USER, PASS);
	       PreparedStatement ps = con.prepareStatement(
	           
	           "SELECT userId FROM users WHERE userId = ? AND TRIM(LOWER(email)) = TRIM(LOWER(?))" 
	       )) {
	      
	      ps.setInt(1, userId); 
	      ps.setString(2, email); 
	      
	      try (ResultSet rs = ps.executeQuery()) {
	          isVerified = rs.next(); 
	      }
	  }
	  return isVerified;
	}

	 
 public boolean updatePassword(int userId, String newPassword) throws Exception {
	    int rowsAffected = 0;
	    Class.forName("com.mysql.cj.jdbc.Driver");
	    try (Connection con = DriverManager.getConnection(URL, USER, PASS);
	         PreparedStatement ps = con.prepareStatement(
	             "UPDATE users SET password = ? WHERE userId = ?"
	         )) {
	        ps.setString(1, newPassword);
	        ps.setInt(2, userId);
	        rowsAffected = ps.executeUpdate();
	        System.out.println("DEBUG: Executed password update for User ID: " + userId + ". Rows affected: " + rowsAffected);
	    }
	        return rowsAffected > 0; 
 }  
 
 public int addToCart(Cart c) throws Exception
 {
     int rows = 0;
     Class.forName("com.mysql.cj.jdbc.Driver");
     try (Connection con = DriverManager.getConnection(URL, USER, PASS);
          PreparedStatement ps = con.prepareStatement(
              "INSERT INTO cart (product_id, product_name, price, quantity, size, userId) VALUES (?,?,?,?,?,?)"
          )) {
         ps.setString(1, c.getProductId());
         ps.setString(2, c.getProductName());
         ps.setDouble(3, c.getPrice());
         ps.setInt(4, c.getQuantity());
         ps.setString(5, c.getSize()); 
         ps.setInt(6, c.getUserId());
         rows = ps.executeUpdate();
     }
     return rows;
 }

 public List<Cart> getUserCart(int userId) throws Exception
 {
     List<Cart> list = new ArrayList<>();
     Class.forName("com.mysql.cj.jdbc.Driver");
     try (Connection con = DriverManager.getConnection(URL, USER, PASS);
          PreparedStatement ps = con.prepareStatement(
              "SELECT * FROM cart WHERE userId = ?"
          )) 
     {
         ps.setInt(1, userId);
         ResultSet rs = ps.executeQuery();
         while (rs.next()) {
             Cart c = new Cart();
             c.setCartId(rs.getInt("id"));
             c.setProductId(rs.getString("product_id"));
             c.setProductName(rs.getString("product_name"));
             c.setPrice(rs.getDouble("price"));
             c.setQuantity(rs.getInt("quantity"));
             c.setSize(rs.getString("size"));
             c.setUserId(rs.getInt("userId"));
             list.add(c);
         }
     }
     return list;
 }

 public boolean removeCartItem(int cartId) throws Exception 
 {
     int rows = 0;
     Class.forName("com.mysql.cj.jdbc.Driver");
     try (Connection con = DriverManager.getConnection(URL, USER, PASS);
          PreparedStatement ps = con.prepareStatement("DELETE FROM cart WHERE id = ?")) {
         ps.setInt(1, cartId);
         rows = ps.executeUpdate();
     }
     return rows > 0;
 }
}
