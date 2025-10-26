<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Login | Online Shopping</title>
<link rel="stylesheet" href="./CSS1/Login.css">
</head>
<body>

<div class="split-page-wrapper"> <div class="login-panel"> <div class="login container">
            <h1>Welcome Back!</h1>
            <p>Please enter your User ID and Password</p>
        
            <% 
                String error = request.getParameter("error");
                String msg = request.getParameter("msg");
                // Removed the style attribute from inline print statements for clean CSS
                if ("invalid_credentials".equals(error)) {
                    out.println("<p class='error-msg'>Invalid User ID or Password. Try again.</p>");
                } else if ("access_denied".equals(error)) {
                    out.println("<p class='error-msg'>Please log in to view that page.</p>");
                } else if ("logged_out".equals(msg)) {
                    out.println("<p class='success-msg'>You have been successfully logged out.</p>");
                } else if ("reset_success".equals(msg)) {
                    out.println("<p class='success-msg'>Password reset successful! Please log in.</p>");
                }
            %>

            <form action="loginAction.jsp" method="post">
                       		
                <input type="text" name="uid" placeholder="Enter User ID"
                       title="Enter only digits" pattern="\d+" required>
                		
                <input type="password" name="pa" placeholder="Enter Password" required>
                   
                <div class="buttons">
                    <button type="submit" class="btn">Login</button>
                </div>
                
                <p class="forgot-link">
                    <a href="ForgotPass.jsp">Forgot Password?</a>
                </p>

            </form>
        </div>
    </div> <div class="image-panel"> <img src="./CSS1/image/intro.jpg" alt="Woman shopping online with colorful sweater" class="promo-image">
    </div>

</div> </body>
</html>