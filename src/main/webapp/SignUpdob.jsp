<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Sign Up | Date of Birth</title>
<link rel="stylesheet" href="./CSS1/Login.css">
</head>
<body>

<div class="split-page-wrapper">
    
    <div class="content-panel">
        <div class="login container">
            <h1>Create Your Account</h1>
            <p class="tagline">Just a few more details to complete your profile.</p>
            <p>Please enter your date of birth below.</p>

            <form action="SignUpphno.jsp" method="post">
                <input type="date" id="dob" name="dob" 
                       title="Please enter your date of birth" 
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
    // SAVES THE PASSWORD FROM THE PREVIOUS PAGE (SignUppass.jsp)
    if(request.getParameter("pa") != null){
        session.setAttribute("pa", request.getParameter("pa"));
    }
%>
</body>
</html>
