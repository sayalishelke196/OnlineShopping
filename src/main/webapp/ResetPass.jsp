<%@page import="com.model.DAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    String uidStr = request.getParameter("uid");
    String email = request.getParameter("em");
    String newPassword = request.getParameter("new_pa");

    DAO dao = new DAO();

    if (newPassword != null) {
      
        Integer tempUid = (Integer) session.getAttribute("tempUserId");
        if (tempUid != null) {
            boolean success = dao.updatePassword(tempUid, newPassword);
            session.removeAttribute("tempUserId"); 

            if (success) {
                response.sendRedirect("login.jsp?msg=reset_success");
                return;
            } else {
                response.sendRedirect("ForgotPass.jsp?error=update_fail");
                return;
            }
        }
    } else if (uidStr != null && email != null) {
        
        try {
            
            uidStr = uidStr.trim();
            email = email.trim(); 
            
            int userId = Integer.parseInt(uidStr);
            boolean isVerified = dao.verifyUserAndEmail(userId, email);

            if (isVerified) {
                
                session.setAttribute("tempUserId", userId); 
               
            } else {
                response.sendRedirect("ForgotPass.jsp?error=verify_fail");
                return;
            }
        } catch (NumberFormatException e) {
           
            response.sendRedirect("ForgotPass.jsp?error=invalid_id_format");
            return;
        } catch (Exception e) {
            
            e.printStackTrace();
            response.sendRedirect("ForgotPass.jsp?error=db");
            return;
        }
    } 
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Set New Password</title>
    <link rel="stylesheet" href="./CSS1/login.css">
</head>
<body>
    <div class="forgot container">
        <% 
            if (session.getAttribute("tempUserId") != null) { 
        %>
            <h1>Set Your New Password</h1>
            <p>Please enter your new password to complete the reset process.</p>
            
            <form action="ResetPass.jsp" method="post">
                <input type="password" name="new_pa" placeholder="Enter New Password" required>
                
                <div class="buttons">
                    <button type="submit" class="btn">Update Password</button>
                </div>
            </form>
        <% } else { %>
            <p>Please <a href="ForgotPass.jsp">start the password reset process</a>.</p>
        <% } %>
    </div>
</body>
</html>