<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Sign Up | Name</title>
<link rel="stylesheet" href="./CSS1/Login.css">
</head>
<body>

<div class="split-page-wrapper">
    
    
    <div class="content-panel">
        <div class="login container">
            <h1>Create Your Account</h1>
            <p class="tagline">We just need your full name to get started.</p>
            <p>Please enter your legal name below.</p>

            <form action="SignUpem.jsp" method="post">
                <input type="text" id="name" name="name" 
                       placeholder="Enter your full name" 
                       pattern="[A-Za-z\s]+" 
                       title="Please enter letters only" 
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
    // SAVES THE USER ID (uid) FROM THE PREVIOUS PAGE (SignUpuid.jsp)
    if(request.getParameter("uid") != null){
        session.setAttribute("uid", request.getParameter("uid"));
    }
%>
</body>
</html>
