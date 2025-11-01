<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.model.DAO, com.model.Cart" %>

<%
    
    Object userIdObj = session.getAttribute("userId");
    if (userIdObj == null) {
        response.sendRedirect("login.jsp?message=Please log in to add items to your cart.");
        return;
    }
    int userId = (Integer) userIdObj;
    
   
    String productId = request.getParameter("productId");
    String productName = request.getParameter("productName");
    String priceParam = request.getParameter("price");
    String quantityParam = request.getParameter("quantity");
    String size = request.getParameter("size"); 

    
    double price = 0.0;
    int quantity = 0;
    String status = "";

    try {
        price = Double.parseDouble(priceParam);
        quantity = Integer.parseInt(quantityParam);
        
        
        Cart cartItem = new Cart();
        cartItem.setProductId(productId);
        cartItem.setProductName(productName);
        cartItem.setPrice(price);
        cartItem.setQuantity(quantity);
        cartItem.setSize(size != null ? size : "N/A"); 
        cartItem.setUserId(userId);
        
        
        DAO dao = new DAO();
        int rows = dao.addToCart(cartItem);
        
        if (rows > 0) {
            status = "success";
        } else {
            status = "failure";
        }
        
    } catch (NumberFormatException e) {
        status = "Invalid data format.";
        System.err.println("Error parsing price/quantity: " + e.getMessage());
    } catch (Exception e) {
        status = "Database error occurred.";
        System.err.println("DAO Error in AddtocartAction: " + e.getMessage());
    }

   
    if ("success".equals(status)) {
        response.sendRedirect("Cart.jsp?message=Item added to cart successfully!");
    } else {
        response.sendRedirect("Cart.jsp?error=Failed to add item to cart: " + status);
    }
%>
