<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Sign Up | User ID</title>
<link rel="stylesheet" href="./CSS1/Login.css">
</head>
<body>

<div class="split-page-wrapper">
    
    
    <div class="content-panel">
        <div class="login container">
            <h1>Create Your Account</h1>
            <p class="tagline">Welcome! Let's get started.</p>
            <p>Please enter your desired User ID below (digits only).</p>

            <form action="SignUpnm.jsp" method="post">
                <input type="text" name="uid" 
                       placeholder="Enter ID (e.g., 1001)"
                       title="Enter only digits" 
                       pattern="\d+" 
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
    // No session logic needed here, as this is the FIRST page.
    // The data (UID) is passed via POST to SignUpnm.jsp.
%>
</body>
</html>
