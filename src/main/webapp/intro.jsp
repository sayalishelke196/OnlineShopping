<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Welcome | Online Shopping</title>
<link rel="stylesheet" href="./CSS1/intro.css">
</head>
<body>

	<div class="intro-screen" id="intro">
		<h1>🛍️ Welcome to Online Shopping</h1>
		<p>Style your world with us!</p>
	</div>

	<div class="main-content" id="main">
		<div class="container">
			<h1>Welcome to Online Shopping</h1>
			<p>Please Sign In or Login to continue</p>
			<form>
				<h3>
					<a href="SignUp.jsp">Sign Up</a>
				</h3>
				<h3>
					If already registered? <a href="login.jsp">Login</a>
				</h3>
			</form>
		</div>
	</div>

	<script>
    // Wait for 10 seconds, then hide intro and show main content
    setTimeout(() => {
        document.getElementById("intro").style.display = "none";
        document.getElementById("main").style.display = "block";
    }, 3000); // 10 seconds = 10000 milliseconds
</script>

</body>
</html>
