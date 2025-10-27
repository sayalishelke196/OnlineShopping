<!-- AddtocartAction.jsp -->
<%@ page import="java.sql.*" %>
<%
    String productId = request.getParameter("productId");
    String productName = request.getParameter("productName");
    String price = request.getParameter("price");
    String quantity = request.getParameter("quantity");
    String size = request.getParameter("size");

    Connection con = null;
    PreparedStatement ps = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/nacs2", "root", "shelke19");

        ps = con.prepareStatement("INSERT INTO cart(product_id, product_name, price, quantity, size) VALUES (?, ?, ?, ?, ?)");
        ps.setString(1, productId);
        ps.setString(2, productName);
        ps.setString(3, price);
        ps.setString(4, quantity);
        ps.setString(5, size);

        int i = ps.executeUpdate();

        if (i > 0) {
            response.sendRedirect("Cart.jsp");
        } else {
            out.println("<h3 style='color:red;'>⚠️ Failed to add product to cart. Please try again.</h3>");
        }

    } catch (Exception e) {
        out.println("<h3 style='color:red;'>Error: " + e.getMessage() + "</h3>");
        e.printStackTrace();
    } finally {
        try {
            if (ps != null) ps.close();
            if (con != null) con.close();
        } catch (Exception ex) { }
    }
%>
