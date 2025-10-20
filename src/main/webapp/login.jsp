<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Login | Online Shopping</title>
<link rel="stylesheet" href="./CSS1/login.css">
</head>
<body>

<div class="login container">
    <h1>Welcome Back!</h1>
    <p>Please enter your User ID and Password</p>

    <% 
        String error = request.getParameter("error");
        String msg = request.getParameter("msg");
        if ("invalid_credentials".equals(error)) {
            out.println("<p style='color:red;'>Invalid User ID or Password. Try again.</p>");
        } else if ("access_denied".equals(error)) {
            out.println("<p style='color:red;'>Please log in to view that page.</p>");
        } else if ("logged_out".equals(msg)) {
            out.println("<p style='color:green;'>You have been successfully logged out.</p>");
        } else if ("reset_success".equals(msg)) {
            out.println("<p style='color:green;'>Password reset successful! Please log in.</p>");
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

</body>
</html>