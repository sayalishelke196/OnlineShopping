<%@page import="com.model.DAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); 
    response.setHeader("Pragma", "no-cache"); 
    response.setHeader("Expires", "0"); 

    String uidStr = request.getParameter("uid");
    String password = request.getParameter("pa");

    if (uidStr == null || uidStr.trim().isEmpty() || password == null || password.trim().isEmpty()) {
        response.sendRedirect("login.jsp?error=missing_credentials");
        return;
    }

    try {
        int userId = Integer.parseInt(uidStr);
        
        DAO dao = new DAO();
        
        boolean isValid = dao.validateUser(userId, password);

        if (isValid)
        {
           
            session.setAttribute("userId", userId); 
            response.sendRedirect("Home.jsp");
        } 
        else
        {
            response.sendRedirect("login.jsp?error=invalid_credentials");
        }
    } 
    catch (NumberFormatException e) 
    {
        response.sendRedirect("login.jsp?error=format");
    }
    catch (Exception e)
    {
        e.printStackTrace();
        response.sendRedirect("login.jsp?error=db_error");
    }
%>