<%@page import="com.model.DAO"%>
<%@page import="com.model.Data"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html><head><meta charset="UTF-8"><title>Action</title></head><body>
<%
try {
    String gender = request.getParameter("gn");
    if(gender != null) {
        session.setAttribute("gn", gender);
    } 

    String uid = (String) session.getAttribute("uid");
    String fn = (String) session.getAttribute("name");
    String em = (String) session.getAttribute("em");
    String pa = (String) session.getAttribute("pa");
    String dob = (String) session.getAttribute("dob");
    String phno = (String) session.getAttribute("phno");
    String gn = (String) session.getAttribute("gn");
    
 
    if(uid != null && fn != null && em != null && pa != null && dob != null && phno != null && gn != null)
    {
        Integer userId = Integer.parseInt(uid);
        Long phoneno = Long.parseLong(phno);

        Data d = new Data();
        d.setUserId(userId);
        d.setFullName(fn);
        d.setEmail(em);
        d.setPassword(pa);
        d.setDob(dob);
        d.setPhoneno(phoneno);
        d.setGender(gn);

        DAO dao = new DAO();
        int res = dao.sigUp(d);
        
        if(res > 0) {
            session.invalidate();
            response.sendRedirect("Success.jsp?msg=valid");
        } else {
            response.sendRedirect("Success.jsp?msg=invalid");
        }
    } else {
        response.sendRedirect("Success.jsp?msg=invalid");
    }
} catch(Exception e){
    e.printStackTrace();
    response.sendRedirect("Success.jsp?msg=invalid");
}
%>
</body>
</html>