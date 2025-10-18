<%
String msg = request.getParameter("msg");
if("valid".equals(msg)){
%>
<h2 style="color:green;">Account Registered Successfully!</h2>
<a href="index.jsp">Go to Login</a>
<%
} else {
%>
<h2 style="color:red;">Something Went Wrong. Please Try Again.</h2>
<a href="SignUp.jsp">Retry</a>
<%
}
%>
