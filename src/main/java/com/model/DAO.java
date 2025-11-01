package com.model;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.Vector;

import javax.sql.rowset.JdbcRowSet;
import javax.sql.rowset.RowSetFactory;
import javax.sql.rowset.RowSetProvider;

import com.model.Cart;
import com.model.product;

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
 
 public int placeCartOrder(int userId) throws Exception {
	    int newOrderId = -1;
	    
	    // 1. Fetch items from the cart first (using your existing method)
	    // NOTE: This assumes you have getUserCart(int userId) defined in DAO.java
	    List<Cart> cartItems = this.getUserCart(userId); 
	    if (cartItems.isEmpty()) {
	        return -1; // Cart is empty, cannot proceed
	    }
	    
	    // Calculate total amount for the Order table
	    double grandTotal = 0.0;
	    for (Cart item : cartItems) {
	        grandTotal += (item.getPrice() * item.getQuantity());
	    }

	    // Start Transaction Management
	    Connection con = null;
	    try {
	        // NOTE: This assumes your private Connection getConnection() method is available
	        con = getConnection();
	        con.setAutoCommit(false); // Start transaction

	        // --- Step A: Create the Order Header (Get the generated Order ID) ---
	        // Ensure your 'orders' table has order_date and status columns
	        String orderSql = "INSERT INTO orders (userId, total_amount, order_date, status) VALUES (?, ?, NOW(), 'Pending')";
	        try (PreparedStatement orderPs = con.prepareStatement(orderSql, Statement.RETURN_GENERATED_KEYS)) {
	            orderPs.setInt(1, userId);
	            orderPs.setDouble(2, grandTotal);
	            
	            if (orderPs.executeUpdate() > 0) {
	                try (ResultSet rs = orderPs.getGeneratedKeys()) {
	                    if (rs.next()) {
	                        newOrderId = rs.getInt(1);
	                    }
	                }
	            } else {
	                con.rollback(); 
	                return -1;
	            }
	        }

	        // --- Step B: Insert Cart Items into OrderItems Table ---
	        String itemSql = "INSERT INTO order_items (order_id, product_id, product_name, quantity, price) VALUES (?, ?, ?, ?, ?)";
	        try (PreparedStatement itemPs = con.prepareStatement(itemSql)) {
	            for (Cart item : cartItems) {
	                itemPs.setInt(1, newOrderId);
	                itemPs.setString(2, item.getProductId());
	                itemPs.setString(3, item.getProductName());
	                itemPs.setInt(4, item.getQuantity());
	                itemPs.setDouble(5, item.getPrice());
	                itemPs.addBatch();
	            }
	            itemPs.executeBatch();
	        }

	        // --- Step C: Clear the User's Cart ---
	        String clearCartSql = "DELETE FROM cart WHERE userId = ?";
	        try (PreparedStatement clearPs = con.prepareStatement(clearCartSql)) {
	            clearPs.setInt(1, userId);
	            clearPs.executeUpdate();
	        }

	        // --- Step D: Commit the Transaction ---
	        con.commit();
	        
	    } catch (Exception e) {
	        // Rollback on any failure to maintain database consistency
	        if (con != null) con.rollback(); 
	        throw new Exception("Cart Order failed: " + e.getMessage(), e);
	    } finally {
	        // Restore auto-commit and close the connection
	        if (con != null) {
	            con.setAutoCommit(true); 
	            con.close();
	        }
	    }
	    
	    return newOrderId;
	}

 public int updateOrderDetails(int orderId, String fullName, String address, String mobile, String paymentType) {
	    int rowsAffected = 0;
	    // We update the status to 'Confirmed' here
	    String sql = "UPDATE orders SET shipping_name = ?, shipping_address = ?, mobile_number = ?, payment_method = ?, status = 'Confirmed' WHERE order_id = ?";
	   
	    try (Connection con = getConnection();
	         PreparedStatement ps = con.prepareStatement(sql)) {
	        
	        ps.setString(1, fullName);
	        ps.setString(2, address);
	        ps.setString(3, mobile);
	        ps.setString(4, paymentType);
	        ps.setInt(5, orderId);

	        rowsAffected = ps.executeUpdate();
	        
	    } catch (Exception e) {
	        System.err.println("Error updating final order details: " + e.getMessage());
	    }
	    return rowsAffected;
	}

 
 public List<product> searchProducts(String query) throws Exception {
     List<product> products = new ArrayList<>();
     
     
     String SQL_SEARCH = "SELECT * FROM product WHERE name LIKE ? OR description LIKE ? OR category LIKE ?";
     
     
     String searchPattern = "%" + query.toLowerCase() + "%";

     // THIS WILL NOW WORK!
     try (Connection connection = getConnection();
          PreparedStatement preparedStatement = connection.prepareStatement(SQL_SEARCH)) {

        
         preparedStatement.setString(1, searchPattern);
         preparedStatement.setString(2, searchPattern);
         preparedStatement.setString(3, searchPattern);
         
         try (ResultSet rs = preparedStatement.executeQuery()) { // Added try-with-resources for ResultSet
         
             while (rs.next()) {
                 product p = new product();
                
                 p.setId(rs.getInt("product_id")); 
                 p.setName(rs.getString("name"));
                 p.setDescription(rs.getString("description"));
                 p.setPrice(rs.getDouble("price"));
                 p.setCategory(rs.getString("category"));
                 p.setImagePath(rs.getString("image_path"));

                 products.add(p);
             }
         }
     } 
     
     return products;
 }

 private Connection getConnection() throws Exception {
	    Class.forName("com.mysql.cj.jdbc.Driver");
	    return DriverManager.getConnection(URL, USER, PASS);
	}
 
//Inside com.model.DAO.java


public product getProductById(int productId) throws Exception {
  product p = null;
  // SQL uses product_id column name from your database
  String SQL_SELECT = "SELECT * FROM product WHERE product_id = ?";
  
  // Use try-with-resources for automatic closing of Connection and PreparedStatement
  // Assuming your getConnection() method uses the defined URL, USER, and PASS.
  try (Connection connection = getConnection();
       PreparedStatement preparedStatement = connection.prepareStatement(SQL_SELECT)) {

      preparedStatement.setInt(1, productId);
      
      try (ResultSet rs = preparedStatement.executeQuery()) {
          
          if (rs.next()) {
              p = new product();
              
              // Map all columns from the ResultSet to the product object
              p.setId(rs.getInt("product_id"));
              p.setName(rs.getString("name"));
              p.setDescription(rs.getString("description"));
              p.setPrice(rs.getDouble("price"));
              p.setCategory(rs.getString("category"));
              p.setImagePath(rs.getString("image_path"));
          }
      }
  } 
  
  // Returns the product object (or null if not found)
  return p;
}
//Inside com.model.DAO.java

/**
* Fetches the high-level order details by Order ID.
*/
public List<Order> getOrdersByUserId(int userId) throws Exception {
    List<Order> orders = new ArrayList<>();
    // Order by order_id DESC to get the newest orders first
    String SQL_ORDERS_BY_USER = "SELECT * FROM orders WHERE userId = ? ORDER BY order_id DESC";

    try (Connection con = getConnection();
         PreparedStatement ps = con.prepareStatement(SQL_ORDERS_BY_USER)) {

        ps.setInt(1, userId);

        try (ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Order order = new Order();
                // Map the core fields (required for the summary list)
                order.setOrderId(rs.getInt("order_id"));
                order.setUserId(rs.getInt("userId"));
                order.setOrderDate(rs.getTimestamp("order_date"));
                order.setTotalAmount(rs.getDouble("total_amount"));
                order.setStatus(rs.getString("status"));
                
                // Note: Shipping details are not needed for the summary list, 
                // but setting them here doesn't hurt if the columns exist.
                order.setShippingName(rs.getString("shipping_name")); 
                order.setMobileNumber(rs.getString("mobile_number")); 
                
                orders.add(order);
            }
        }
    }
    return orders;
}


/**
 * Fetches all specific products/items belonging to a single order.
 * NOTE: This is likely a duplicate of getOrderItemsByOrderId which you already have,
 * but including it here for completeness if you prefer a different naming convention.
 * If you already have getOrderItemsByOrderId, you can skip this one.
 */
public List<OrderItem> getOrderItemsByOrderId(int orderId) throws Exception {
    List<OrderItem> items = new ArrayList<>();
    String SQL_ITEMS = "SELECT * FROM order_items WHERE order_id = ?";
    
    try (Connection con = getConnection();
         PreparedStatement ps = con.prepareStatement(SQL_ITEMS)) {
        
        ps.setInt(1, orderId);
        
        try (ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                OrderItem item = new OrderItem();
                item.setItemId(rs.getInt("item_id"));
                item.setOrderId(rs.getInt("order_id"));
                item.setProductId(rs.getString("product_id"));
                item.setProductName(rs.getString("product_name"));
                item.setPrice(rs.getDouble("price"));
                item.setQuantity(rs.getInt("quantity"));
                items.add(item);
            }
        }
    }
    return items;
}

//Inside com.model.DAO.java

/**
* Fetches the high-level order details by Order ID.
* @param orderId The ID of the order to retrieve.
* @return The Order object populated with details, or null if not found.
*/
public Order getOrderById(int orderId) throws Exception {
 Order order = null;
 String SQL_ORDER = "SELECT * FROM orders WHERE order_id = ?";
 
 // Ensure you have a working getConnection() method defined somewhere in DAO
 try (Connection con = getConnection();
      PreparedStatement ps = con.prepareStatement(SQL_ORDER)) {
     
     ps.setInt(1, orderId);
     
     try (ResultSet rs = ps.executeQuery()) {
         if (rs.next()) {
             order = new Order();
             // Map the core fields
             order.setOrderId(rs.getInt("order_id"));
             order.setUserId(rs.getInt("userId"));
             order.setOrderDate(rs.getTimestamp("order_date"));
             order.setTotalAmount(rs.getDouble("total_amount"));
             order.setStatus(rs.getString("status"));
             
             // Map the shipping/payment fields (required by orderConfirmation.jsp)
             order.setShippingName(rs.getString("shipping_name"));
             order.setShippingAddress(rs.getString("shipping_address"));
             order.setMobileNumber(rs.getString("mobile_number"));
             order.setPaymentMethod(rs.getString("payment_method"));
         }
     }
 }
 // Note: Add proper error handling (try-catch or throws Exception) as per your DAO structure.
 return order;
}

//Inside com.model.DAO.java

/**
* Processes a single-item "Buy Now" purchase transactionally.
* 1. Creates a new Order header.
* 2. Inserts the single item into order_items.
* @return The generated Order ID, or -1 on failure.
*/
public int placeSingleOrder(int userId, product p, int quantity) throws Exception {
 int generatedOrderId = -1;
 String SQL_ORDER = "INSERT INTO orders (userId, total_amount, order_date, status) VALUES (?, ?, NOW(), 'Pending')";
 String SQL_ITEM = "INSERT INTO order_items (order_id, product_id, product_name, price, quantity) VALUES (?, ?, ?, ?, ?)";
 
 double totalAmount = p.getPrice() * quantity;
 
 Connection con = null; 
 
 try {
     con = getConnection();
     con.setAutoCommit(false); // Start transaction
     
     // --- 1. Insert Order Header and Get ID ---
     try (PreparedStatement psOrder = con.prepareStatement(SQL_ORDER, Statement.RETURN_GENERATED_KEYS)) {
         psOrder.setInt(1, userId);
         psOrder.setDouble(2, totalAmount);
         
         if (psOrder.executeUpdate() > 0) {
             try (ResultSet rs = psOrder.getGeneratedKeys()) {
                 if (rs.next()) {
                     generatedOrderId = rs.getInt(1);
                 }
             }
         }
     }

     // --- 2. Insert Single Order Item ---
     if (generatedOrderId != -1) {
         try (PreparedStatement psItem = con.prepareStatement(SQL_ITEM)) {
             psItem.setInt(1, generatedOrderId);
             psItem.setInt(2, p.getId());
             psItem.setString(3, p.getName());
             psItem.setDouble(4, p.getPrice());
             psItem.setInt(5, quantity);
             psItem.executeUpdate();
         }
         
         con.commit(); // Commit if both succeed
     } else {
         con.rollback(); 
         generatedOrderId = -1;
     }

 } catch (SQLException e) {
     try {
         if (con != null) con.rollback(); 
     } catch (SQLException rollbackEx) { /* ignored */ }
     throw new Exception("Single Order failed: " + e.getMessage());
 } finally {
     if (con != null) {
         con.setAutoCommit(true);
         con.close();
     }
 }
 
 return generatedOrderId;
}
}