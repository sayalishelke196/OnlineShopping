<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.model.DAO" %>

<%
    
    String orderIdParam = request.getParameter("orderId");
    
    
    String fullName = request.getParameter("fullName");
    String mobile = request.getParameter("mobile");
    String address = request.getParameter("address");
    String paymentType = request.getParameter("paymentType"); 

    
    if (orderIdParam == null || fullName == null || address == null || mobile == null || paymentType == null || paymentType.isEmpty()) 
    {
        
        response.sendRedirect("checkout.jsp?orderId=" + orderIdParam + "&error=Please fill in all required details.");
        return;
    }
    
    int orderId = -1;

    try {
        orderId = Integer.parseInt(orderIdParam);
        DAO dao = new DAO();
        
        
        int rowsAffected = dao.updateOrderDetails(orderId, fullName, address, mobile, paymentType);

        if (rowsAffected > 0) {
         
            response.sendRedirect("orderConfirmation.jsp?orderId=" + orderId);
            return;
        } else {
            
            response.sendRedirect("checkout.jsp?orderId=" + orderId + "&error=Failed to finalize order details. The order might have been processed already or is invalid.");
        }
        
    } catch (NumberFormatException e) {
        
        response.sendRedirect("Cart.jsp?error=Invalid Order ID format encountered.");
    } catch (Exception e) {
        System.err.println("Final Order Action Severe Error: " + e.getMessage());
        
        response.sendRedirect("checkout.jsp?orderId=" + orderId + "&error=A critical server error occurred during purchase confirmation. Please contact support.");
    }
%>
