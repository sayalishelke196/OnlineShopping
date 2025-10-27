<!-- Addtocard.jsp -->
<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
<title>Add to Cart</title>
</head>
<body>

<%
    String id = request.getParameter("productId");
    String name = request.getParameter("productName");
    String price = request.getParameter("price");
    String quantity = request.getParameter("quantity");
    String size = request.getParameter("size");
%>

<form action="AddtocartAction.jsp" method="post">
    <input type="hidden" name="productId" value="<%= id %>">
    <input type="hidden" name="productName" value="<%= name %>">
    <input type="hidden" name="price" value="<%= price %>">
    <input type="hidden" name="quantity" value="<%= quantity %>">
    <input type="hidden" name="size" value="<%= size %>">

    <h2>Adding <%= name %> to your cart...</h2>
    <p>Confirm to proceed.</p>
    <button type="submit">✅ Confirm Add to Cart</button>
    <button type="button" onclick="history.back()">❌ Cancel</button>
</form>

</body>
</html>
