<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Sign Up Page</title>
<link rel="stylesheet" href="./CSS1/login.css">
</head>
<body>

<div class="signup container">
    <h1>Create Your Account</h1>
    <p>Please fill in your details below</p>

    <form action="SignUpem.jsp" method="post">
    <input type="text" id="name" name="name" 
           placeholder="Enter your full name" 
           pattern="[A-Za-z\s]+" 
           title="Please enter letters only" 
           required>
        
        
           <div class="buttons">
    			<button type="submit" class="btn">Next</button>
    			<button type="reset" class="btn btn-clear">Reset</button>
			</div>
           
            
        </div>
    </form>
</div>
<%
    // Save the user ID in session
    if(request.getParameter("name") != null){
        session.setAttribute("name", request.getParameter("name"));
    }
%>
</body>
</html>
