<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Sign Up Page</title>
<link rel="stylesheet" href="./CSS1/Login.css">
</head>
<body>

<div class="split-page-wrapper">
    
    
    <div class="content-panel">
        <div class="login container">
            <h1>Create Your Account</h1>
            
           
            <p class="tagline">We just need your email to continue.</p>

            <form action="SignUppass.jsp" method="post">
                <input type="email" name="em" 
                       placeholder="Enter your email" 
                       title="Please enter a valid email address" 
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
    //storing the name attribute in the session (assuming it came from the previous page)
    if(request.getParameter("name") != null){
        session.setAttribute("name", request.getParameter("name"));
    }
%>
</body>
</html>
