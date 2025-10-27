<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Success!</title>
    <!-- Link to external CSS for font consistency -->
    <link rel="stylesheet" href="main.css">
    
    <!-- Load Tailwind CSS -->
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="flex items-center justify-center min-h-screen bg-gray-50">

    <div class="bg-white p-10 rounded-xl shadow-xl w-full max-w-md text-center border-t-4 border-green-500">
        
        <!-- Success Icon -->
        <div class="text-green-500 mb-6 mx-auto w-20 h-20 flex items-center justify-center rounded-full bg-green-100">
            <!-- Checkmark icon -->
            <svg xmlns="http://www.w3.org/2000/svg" class="h-10 w-10" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"/><polyline points="22 4 12 14.01 9 11.01"/></svg>
        </div>

        <h1 class="text-3xl font-extrabold text-gray-800 mb-3">
            Account Created Successfully!
        </h1>
        
        <p class="text-gray-600 mb-8">
            You are all set. Start exploring our great products!
        </p>
        
        <!-- Call to Action Button -->
        <a href="Home.jsp" class="inline-block w-full py-3 px-4 bg-blue-600 text-white font-semibold rounded-lg hover:bg-blue-700 transition duration-300 shadow-md transform hover:scale-[1.01] active:scale-100">
            Go to Home Page
        </a>
    </div>

</body>
</html>
