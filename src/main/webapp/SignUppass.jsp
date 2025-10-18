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

    <form action="SignUpdob.jsp" method="post">
        <input type="text" name="pa" placeholder="Enter Password"
               title="Enter only Digit With Special Character" required>
        
           <div class="buttons">
    			<button type="submit" class="btn">Next</button>
    			<button type="reset" class="btn btn-clear">Reset</button>
			</div>
           
        </div>
    </form>
</div>

<%
   
    if(request.getParameter("em") != null){
        session.setAttribute("em", request.getParameter("em"));
        response.sendRedirect("SignUppass.jsp"); 
        return;
    }
%>
</body>
</html>