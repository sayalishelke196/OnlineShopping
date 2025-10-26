<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registration Status</title>
    <!-- Load Tailwind CSS -->
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        /* Minimal CSS for font only */
        @import url('https://fonts.googleapis.com/css2?family=Inter:wght@100..900&display=swap');
        body {
            font-family: 'Inter', sans-serif;
            background-color: #f3f4f6;
        }
    </style>
</head>
<body class="flex items-center justify-center min-h-screen bg-gray-100">

<%
    // Get the message parameter from the request
    String msg = request.getParameter("msg");

    // Check if registration was successful ("valid")
    if ("valid".equals(msg)) {
        // SUCCESS: Redirect immediately to home.jsp, passing the 'msg=valid' 
        // parameter so home.jsp can show the "Account Registered Successfully!" banner.
        response.sendRedirect("Home.jsp?msg=valid");
        return; // Stop processing the rest of this page
    } else {
        // ERROR: Display an error message and the retry link
%>

    <div class="bg-white p-8 rounded-xl shadow-2xl w-full max-w-sm text-center">
        <div class="text-red-500 mb-4 mx-auto w-16 h-16 flex items-center justify-center rounded-full bg-red-100">
         
            <svg xmlns="http://www.w3.org/2000/svg" class="h-8 w-8" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"/><line x1="15" y1="9" x2="9" y2="15"/><line x1="9" y1="9" x2="15" y2="15"/></svg>
        </div>
        <h2 class="text-2xl font-bold text-red-600 mb-4">Registration Failed</h2>
        <p class="text-gray-600 mb-6">Something went wrong during registration. Please try again.</p>
        
        
        <a href="SignUp.jsp" class="inline-block w-full py-3 px-4 bg-blue-500 text-white font-semibold rounded-lg hover:bg-blue-600 transition duration-200 shadow-md">
            Retry Registration
        </a>
    </div>

<%
    }
%>

</body>
</html>
