<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
<title>Checkout</title>
<link rel="stylesheet" href="./CSS1/checkout.css">
</head>
<body>
<h1>🧾 Checkout</h1>

<form action="generatebill.jsp" method="post" class="checkout-form">
    <label>Full Name:</label>
    <input type="text" name="fullname" required>

    <label>Address:</label>
    <textarea name="address" rows="3" required></textarea>

    <label>Contact Number:</label>
    <input type="text" name="phone" required pattern="[0-9]{10}" placeholder="10-digit number">

    <label>Payment Method:</label>
    <select name="payment">
        <option value="COD">Cash on Delivery</option>
        <option value="UPI">UPI</option>
        <option value="Card">Credit/Debit Card</option>
    </select>

    <input type="hidden" name="totalAmount" value="<%= request.getParameter("totalAmount") %>">

    <button type="submit" class="btn">Generate Bill</button>
</form>
</body>
</html>
