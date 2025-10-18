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

    <form action="SignUpgen.jsp" method="post">
        <input type="text" id="phno" name="phno" 
           placeholder="Enter your phone number" 
           pattern="\d{10}" 
           title="Please enter a 10-digit number" 
           maxlength="10"
           required>
        
           <div class="buttons">
    			<button type="submit" class="btn">Next</button>
    			<button type="reset" class="btn btn-clear">Reset</button>
			</div>
           
        </div>
    </form>
</div>
<%
    if(request.getParameter("dob") != null){
        session.setAttribute("dob", request.getParameter("dob"));
        response.sendRedirect("SignUpphno.jsp");
        return;
    }
%>
</body>
</html>