<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Sign Up | Password</title>
<link rel="stylesheet" href="./CSS1/Login.css">
</head>
<body>

<div class="split-page-wrapper">
    
    <!-- LEFT PANEL: Content (Form) -->
    <div class="content-panel">
        <div class="login container">
            <h1>Create Your Account</h1>
            <p class="tagline">Set a secure password for your account.</p>
            <p>Please enter your password below.</p>

            <form action="SignUpdob.jsp" method="post">
                <input type="password" id="pa" name="pa" 
                       placeholder="Enter Password" 
                       title="Enter only Digit With Special Character" 
                       required
                       style="padding: 12px 15px; border: 2px solid #333;">
                
                <div class="buttons">
                    <button type="submit" class="btn">Next</button>
                    <button type="reset" class="btn btn-clear">Reset</button>
                </div>
            </form>
            
            <div class="mt-8 text-sm">
                Already have an account? <a href="login.jsp" class="login-link">Login Here</a>
            </div>
        </div>
    </div>
    
    
    <div class="image-panel"> 
        <img src="./CSS1/image/into.jpg" 
             alt="Online Shopping Promotional Image" 
             class="promo-image">
    </div>

</div> 
<%
    // SAVES THE EMAIL FROM THE PREVIOUS PAGE (SignUpem.jsp)
    if(request.getParameter("em") != null){
        session.setAttribute("em", request.getParameter("em"));
    }
%>
</body>
</html>
