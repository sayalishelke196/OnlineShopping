<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Sign Up | Phone Number</title>
<link rel="stylesheet" href="./CSS1/Login.css">
</head>
<body>

<div class="split-page-wrapper">
    
    
    <div class="content-panel">
        <div class="login container">
            <h1>Create Your Account</h1>
            <p class="tagline">Almost done! Please provide your phone number.</p>
            <p>Please enter your 10-digit phone number below.</p>

            <form action="SignUpgen.jsp" method="post">
                <input type="text" id="phno" name="phno" 
                       placeholder="Enter your phone number" 
                       pattern="\d{10}" 
                       title="Please enter a 10-digit number" 
                       maxlength="10"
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
    // SAVES THE DATE OF BIRTH (DOB) FROM THE PREVIOUS PAGE (SignUpdob.jsp)
    if(request.getParameter("dob") != null){
        session.setAttribute("dob", request.getParameter("dob"));
    }
%>
</body>
</html>
