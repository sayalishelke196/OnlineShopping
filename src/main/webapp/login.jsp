<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Login | Online Shopping</title>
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
            <h1>Welcome Back!</h1>
            <p>Please enter your User ID and Password</p>

            <% 
                String error = request.getParameter("error");
                String msg = request.getParameter("msg");
                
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
                       title="Enter only digits" pattern="\d+" required
                       style="padding: 12px 15px; border: 2px solid #333; width: 100%; display: block; margin-bottom: 15px;">
                		
                <input type="password" name="pa" placeholder="Enter Password" required
                       style="padding: 12px 15px; border: 2px solid #333; width: 100%; display: block;">
                   
                <div class="buttons">
                    <button type="submit" class="btn">Login</button>
                </div>
                
                <p class="forgot-link">
                    <a href="ForgotPass.jsp" class="login-link">Forgot Password?</a>
                </p>

            </form>
            
            <div class="mt-8 text-sm">
                Don't have an account? <a href="SignUpuid.jsp" class="login-link">Sign Up Here</a>
            </div>
            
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
