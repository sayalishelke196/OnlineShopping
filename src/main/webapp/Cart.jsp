<%@ page import="java.sql.*" %>
<html>
<head>
<title>Your Cart</title>
<link rel="stylesheet" href="./CSS1/cart.css">
</head>
<body>
<h1>🛒 Your Shopping Cart</h1>

<table border="1" cellspacing="0" cellpadding="8">
<tr>
<th>ID</th>
<th>Product</th>
<th>Price</th>
<th>Quantity</th>
<th>Size</th>
<th>Total</th>
</tr>

<%
double grandTotal = 0;
try{
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/nacs2","root","shelke19");
    Statement st = con.createStatement();
    ResultSet rs = st.executeQuery("SELECT * FROM cart");

    while(rs.next()){
        double price = Double.parseDouble(rs.getString("price"));
        int qty = Integer.parseInt(rs.getString("quantity"));
        double total = price * qty;
        grandTotal += total;
%>
<tr>
<td><%= rs.getString("product_id") %></td>
<td><%= rs.getString("product_name") %></td>
<td>₹<%= price %></td>
<td><%= qty %></td>
<td><%= rs.getString("size") %></td>
<td>₹<%= total %></td>
</tr>
<%
    }
    con.close();
}catch(Exception e){ out.println(e); }
%>
</table>

<h2>Total Amount: ₹<%= grandTotal %></h2>

<form action="buy.jsp" method="post">
    <input type="hidden" name="totalAmount" value="<%= grandTotal %>">
    <button type="submit" class="checkout-btn">Proceed to Checkout</button>
</form>

</body>
</html>
