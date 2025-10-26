<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Sign Up | Gender</title>
<link rel="stylesheet" href="./CSS1/Login.css">
</head>
<body>

<div class="split-page-wrapper">
    
    
    <div class="content-panel">
        <div class="login container">
            <h1>Create Your Account</h1>
            <p class="tagline">Final step! Please select your gender.</p>
            <p>Your privacy is important to us.</p>

            <form action="SignUpAction.jsp" method="post">
                
                
                <div class="gender-options" style="display: flex; justify-content: space-around; margin-bottom: 30px; padding: 10px; border: 1px solid #ddd; border-radius: 8px;">
                    <label style="font-weight: 500; color: #333;">
                        <input type="radio" name="gn" value="Male" required style="margin-right: 5px;"> Male
                    </label>
                    <label style="font-weight: 500; color: #333;">
                        <input type="radio" name="gn" value="Female" required style="margin-right: 5px;"> Female
                    </label>
                    <label style="font-weight: 500; color: #333;">
                        <input type="radio" name="gn" value="Other" required style="margin-right: 5px;"> Other
                    </label>
                </div>
                
                <div class="buttons">
                    <button type="submit" class="btn">Finish</button>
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
    // SAVES THE PHONE NUMBER (phno) FROM THE PREVIOUS PAGE (SignUpphno.jsp)
    if(request.getParameter("phno") != null){
        session.setAttribute("phno", request.getParameter("phno"));
    }
%>
</body>
</html>
