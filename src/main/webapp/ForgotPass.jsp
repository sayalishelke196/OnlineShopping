<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Forgot Password</title>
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

    <!-- LEFT PANEL: Content (Form) -->
    <div class="content-panel"> 
        <div class="login container">
            <h1>Reset Password</h1>
            <p class="tagline">Enter your User ID and Email to verify your account.</p>

            <% 
                String error = request.getParameter("error");
                if ("verify_fail".equals(error)) {
                    out.println("<p class='error-msg'>Verification failed. Check your ID and Email.</p>");
                }
            %>

            <form action="ResetPass.jsp" method="post">
               		
                <input type="text" name="uid" placeholder="Enter User ID"
                       title="Enter only digits" pattern="\d+" required
                       style="padding: 12px 15px; border: 2px solid #333; width: 100%; display: block; margin-bottom: 15px;">
                		
                <input type="email" name="em" placeholder="Enter Registered Email" required
                       style="padding: 12px 15px; border: 2px solid #333; width: 100%; display: block;">
                   
                <div class="buttons">
                    <button type="submit" class="btn">Verify</button>
                </div>
            </form>
            
            <p class="forgot-link">
                <a href="login.jsp" class="login-link">Back to Login</a>
            </p>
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
