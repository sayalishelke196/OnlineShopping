<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.model.DAO" %>

<%
    
    Object userIdObj = session.getAttribute("userId");
    if (userIdObj == null) {
        
        response.sendRedirect("login.jsp?message=Please log in to proceed to checkout.");
        return;
    }
    int userId = (Integer) userIdObj;
    
    int newOrderId = -1;
    String errorMessage = null;

    try {
        DAO dao = new DAO();
        
        
        newOrderId = dao.placeCartOrder(userId);

        if (newOrderId > 0) {
            
            response.sendRedirect("checkout.jsp?orderId=" + newOrderId);
            return;
        } else {
           
            errorMessage = "Checkout failed. Your cart might be empty or a database error occurred.";
            response.sendRedirect("Cart.jsp?error=" + errorMessage);
        }
        
    } catch (Exception e) {
        System.err.println("Cart to Checkout Action Severe Error: " + e.getMessage());
        
        errorMessage = "Server error during checkout initialization. Please try again.";
        response.sendRedirect("Cart.jsp?error=" + errorMessage);
    }
%>
