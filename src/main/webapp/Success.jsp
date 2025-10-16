<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Registration Status</title>
<link rel="stylesheet" href="./CSS1/login.css">
</head>
<body>

<div class="signup container">
<%
    String msg = request.getParameter("msg");
    if("valid".equals(msg)){
%>
        <h1 style="color: green;">✅ Account Registered Successfully!</h1>
        <a href="login.jsp"><button class="btn">Go to Login</button></a>
<%
    } else {
%>
        <h1 style="color: red;">❌ Something Went Wrong. Please Try Again.</h1>
        <a href="SignUp.jsp"><button class="btn btn-clear">Try Again</button></a>
<%
    }
%>
</div>

</body>
</html>
