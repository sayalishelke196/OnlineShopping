<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>🧾 Order Invoice</title>
    <link rel="stylesheet" href="./CSS1/generatebill.css">
</head>
<body>

<h1>🧾 Order Invoice</h1>

<table>
    <tr>
        <th>Product</th>
        <th>Price</th>
        <th>Qty</th>
        <th>Total</th>
    </tr>

<%
double grandTotal = 0.0;

try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/nacs2", "root", "shelke19");

    PreparedStatement ps = con.prepareStatement("SELECT * FROM cart");
    ResultSet rs = ps.executeQuery();

    while (rs.next()) {
        String pname = rs.getString("product_name");
        double price = rs.getDouble("price");
        int qty = rs.getInt("quantity");
        double total = price * qty;
%>
        <tr>
            <td><%= pname %></td>
            <td>₹<%= price %></td>
            <td><%= qty %></td>
            <td>₹<%= total %></td>
        </tr>
<%
        grandTotal += total;
    }
%>
</table>

<h3 class="total">Grand Total: ₹<%= grandTotal %></h3>
<h4 style="color:green; text-align:center;">✅ Order placed successfully! Your items will be delivered soon.</h4>
<a href="Home.jsp">← Back to Home</a>

<%
    // ✅ Clear the cart after generating bill
    PreparedStatement clear = con.prepareStatement("DELETE FROM cart");
    clear.executeUpdate();
    clear.close();

    con.close();
} catch (Exception e) {
    out.println("<h3 style='color:red; text-align:center;'>Error: " + e.getMessage() + "</h3>");
}
%>

</body>
</html>
