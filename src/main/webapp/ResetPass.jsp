<%@page import="com.model.DAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
   
    DAO dao = new DAO(); 
    
    
    String newPassword = request.getParameter("new_pa");
    String confirmPassword = request.getParameter("confirm_pa"); 

    
    String uidStr = request.getParameter("uid");
    String email = request.getParameter("em");

    
    if (newPassword != null && confirmPassword != null) {
        
     
        if (!newPassword.equals(confirmPassword)) {
            response.sendRedirect("ResetPass.jsp?error=mismatch");
            return;
        }

      
        Integer tempUid = (Integer) session.getAttribute("tempUserId");
        if (tempUid != null) {
            
            try {
                
                boolean success = dao.updatePassword(tempUid, newPassword); 
                
                
                session.removeAttribute("tempUserId"); 

                if (success) {
                    
                    response.sendRedirect("login.jsp?msg=reset_success");
                    return;
                } else {
                   
                    response.sendRedirect("ForgotPass.jsp?error=update_fail"); 
                    return;
                }
            } catch (Exception e) {
                System.err.println("DB Error during password update: " + e.getMessage());
                session.removeAttribute("tempUserId"); // Clear session on critical error
                response.sendRedirect("ForgotPass.jsp?error=db_error"); 
                return;
            }
        }
    } 
    
    
    else if (uidStr != null && email != null) {
        
        try {
            int userId = Integer.parseInt(uidStr.trim());
            String trimmedEmail = email.trim(); 
            
            
            boolean isVerified = dao.verifyUserAndEmail(userId, trimmedEmail); 

            if (isVerified) {
                
                session.setAttribute("tempUserId", userId); 
               
                response.sendRedirect("ResetPass.jsp"); 
                return;
            } else {
                
                response.sendRedirect("ForgotPass.jsp?error=verify_fail");
                return;
            }
        } catch (NumberFormatException e) {
            response.sendRedirect("ForgotPass.jsp?error=invalid_id_format");
            return;
        } catch (Exception e) {
            System.err.println("DB Error during verification: " + e.getMessage());
            response.sendRedirect("ForgotPass.jsp?error=db_error"); 
            return;
        }
    } 
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Set New Password</title>
    <link rel="stylesheet" href="./CSS1/Login.css">
    
    <style>
        .error-msg {
            color: #dc3545; 
            font-weight: 600;
            margin-bottom: 20px;
            text-align: center;
        }
        .success-msg {
            color: #28a745; 
            font-weight: 600;
            margin-bottom: 20px;
            text-align: center;
        }
    </style>
</head>
<body>

<div class="split-page-wrapper">
    
    
    <div class="content-panel"> 
        <div class="login container">
            
            <% 
                
                if (session.getAttribute("tempUserId") != null) { 
            %>
                
                <h1>Set Your New Password</h1>
                <p class="tagline">Please enter and confirm your new password to complete the reset.</p>
                
                <% 
                    String error = request.getParameter("error");
                    if ("mismatch".equals(error)) {
                        out.println("<p class='error-msg'>Passwords do not match. Please re-enter them.</p>");
                    } else if ("update_fail".equals(error)) {
                        out.println("<p class='error-msg'>Password update failed. Please restart the reset process.</p>");
                    }
                %>

                <form action="ResetPass.jsp" method="post">
                    <input type="password" name="new_pa" placeholder="Enter New Password" required
                           style="padding: 12px 15px; border: 2px solid #333; width: 100%; display: block; margin-bottom: 15px;">
                    
                    <input type="password" name="confirm_pa" placeholder="Confirm New Password" required
                           style="padding: 12px 15px; border: 2px solid #333; width: 100%; display: block; margin-bottom: 15px;">
                    
                    <div class="buttons">
                        <button type="submit" class="btn">Update Password</button>
                    </div>
                </form>
                
            <% } else { %>
                
                <h1 class="text-gray-800">Verification Required</h1>
                <p class="error-msg">You must successfully verify your ID and email before setting a new password.</p>
                <p class="mt-4">
                    <a href="ForgotPass.jsp" class="login-link">Start the password reset process</a>
                </p>
            <% } %>

        </div>
    </div> 
    
    
    <div class="image-panel"> 
        <img src="./CSS1/image/into.jpg" 
             alt="Online Shopping Promotional Image" 
             class="promo-image">
    </div>

</div>
</body>
</html>