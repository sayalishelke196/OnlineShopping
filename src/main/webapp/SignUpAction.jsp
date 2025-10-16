<%@page import="com.model.DAO"%>
<%@page import="com.model.Data"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>SignUp Action</title>
</head>
<body>

<%
    try {
        String uid = (String)session.getAttribute("uid");
        String fullName = (String)session.getAttribute("fn");
        String email = (String)session.getAttribute("em");
        String password = (String)session.getAttribute("pa");
        String dob = (String)session.getAttribute("dob");
        String phno = (String)session.getAttribute("phno");
        String gender = (String)session.getAttribute("gn");

        
        Integer userId = Integer.parseInt(uid);
        Long phoneno = Long.parseLong(phno);

        
        Data d = new Data();
        d.setUserId(userId);
        d.setFullName(fullName);
        d.setEmail(email);
        d.setPassword(password);
        d.setDob(dob);
        d.setPhoneno(phoneno);
        d.setGender(gender);

        
        DAO dao = new DAO();
        int res = dao.sigUp(d);

        if(res > 0){
            session.invalidate();
            response.sendRedirect("Success.jsp?msg=valid");
        } else {
            response.sendRedirect("Success.jsp?msg=invalid");
        }

    } catch(Exception e) {
        e.printStackTrace();
        response.sendRedirect("Success.jsp?msg=invalid");
    }
%>

</body>
</html>
