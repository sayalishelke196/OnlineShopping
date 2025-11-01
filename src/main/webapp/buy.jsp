<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.model.DAO, com.model.product" %>

<%
    
    Object userIdObj = session.getAttribute("userId");
    if (userIdObj == null) {
        response.sendRedirect("login.jsp?message=Please log in to complete your purchase.");
        return;
    }
    int userId = (Integer) userIdObj;
    
    
    String productIdParam = request.getParameter("productId");
    String productName = request.getParameter("productName");
    String priceParam = request.getParameter("price");
    String quantityParam = request.getParameter("quantity");
    
    int newOrderId = -1;

    try {
        int productId = Integer.parseInt(productIdParam);
        double price = Double.parseDouble(priceParam);
        int quantity = Integer.parseInt(quantityParam);

       
        product p = new product();
        p.setId(productId);
        p.setName(productName);
        p.setPrice(price);

        
        DAO dao = new DAO();
       
        newOrderId = dao.placeSingleOrder(userId, p, quantity);

        if (newOrderId > 0) {
            
            response.sendRedirect("checkout.jsp?orderId=" + newOrderId);
            return;
        } else {
            response.sendRedirect("Home.jsp?error=Single item purchase failed due to a server error.");
        }
        
    } catch (Exception e) {
        response.sendRedirect("Home.jsp?error=Server error during Buy Now process: " + e.getMessage());
        System.err.println("Buy Now Action Error: " + e.getMessage());
    }
%>