<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.model.DAO" %>

<%
   
    Object userIdObj = session.getAttribute("userId");
    if (userIdObj == null) {
    
        response.sendRedirect("login.jsp?message=Please log in to manage your cart.");
        return;
    }
    
    int userId = (Integer) userIdObj; 

    
    String cartIdParam = request.getParameter("cartId");
    
   
    String status = "";

    if (cartIdParam == null || cartIdParam.isEmpty()) {
        status = "error=Missing cart item ID. Cannot remove item.";
        response.sendRedirect("Cart.jsp?" + status);
        return;
    }

    try {
        int cartId = Integer.parseInt(cartIdParam);
        DAO dao = new DAO();
        
       
        boolean success = dao.removeCartItem(cartId);
        
        if (success) {
            status = "message=Item successfully removed from your cart.";
        } else {
            status = "error=Failed to remove item. Item not found or database error.";
        }
        
    } catch (NumberFormatException e) {
        status = "error=Invalid item ID format.";
        System.err.println("Error parsing cartId in RemoveFromCartAction: " + e.getMessage());
    } catch (Exception e) {
        status = "error=A server error occurred during item removal.";
        System.err.println("DAO Error in RemoveFromCartAction: " + e.getMessage());
    }

   
    response.sendRedirect("Cart.jsp?" + status);
%>
