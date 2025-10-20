<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Forgot Password</title>
<link rel="stylesheet" href="./CSS1/login.css">
</head>
<body>

<div class="forgot container">
    <h1>Reset Password</h1>
    <p>Enter your User ID and Email to verify your account.</p>

    <% 
        String error = request.getParameter("error");
        if ("verify_fail".equals(error)) {
            out.println("<p style='color:red;'>Verification failed. Check your ID and Email.</p>");
        }
    %>

    <form action="ResetPass.jsp" method="post">
       		
        <input type="text" name="uid" placeholder="Enter User ID"
               title="Enter only digits" pattern="\d+" required>
        		
        <input type="email" name="em" placeholder="Enter Registered Email" required>
           
        <div class="buttons">
            <button type="submit" class="btn">Verify</button>
        </div>
	</form>
    <p class="forgot-link"><a href="login.jsp">Back to Login</a></p>
</div>
</body>
</html>