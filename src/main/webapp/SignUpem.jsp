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

    <form action="SignUppass.jsp" method="post">
        <input type="email" name="em" placeholder="Enter email"
               title="Enter only Text" required>
        
           <div class="buttons">
    			<button type="submit" class="btn">Next</button>
    			<button type="reset" class="btn btn-clear">Reset</button>
			</div>
           
        </div>
    </form>
</div>
<%
    if(request.getParameter("name") != null){
        session.setAttribute("name", request.getParameter("name"));
        response.sendRedirect("SignUpem.jsp");
        return;
    }
%>
</body>
</html>