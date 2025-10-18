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

    <form action="SignUpAction.jsp" method="post"> 
        <label><input type="radio" name="gn" value="Male" required> Male</label>
        <label><input type="radio" name="gn" value="Female" required> Female</label>
        <label><input type="radio" name="gn" value="Other" required> Other</label>

        <div class="buttons">
            <button type="submit" class="btn">Finish</button>
            <button type="reset" class="btn btn-clear">Reset</button>
        </div>
    </form>
</div>

<%
    if(request.getParameter("phno") != null){
        session.setAttribute("phno", request.getParameter("phno"));
        response.sendRedirect("SignUpgen.jsp"); 
        return;
    }
%>
</body>
</html>