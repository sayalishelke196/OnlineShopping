<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Welcome | Online Shopping</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
       
        body {
            font-family: 'Inter', sans-serif;
        }

       
        #splash-screen {
            
            background-image: url('./CSS1/image/intro2.jpg');
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            
            
            background-color: rgba(0, 0, 0, 0.7); 
            background-blend-mode: multiply; 
            
            transition-property: opacity;
            transition-duration: 500ms;
            transition-timing-function: cubic-bezier(0.4, 0, 0.2, 1);
        }

        .splash-text {
            display: inline-block;
            overflow: hidden;
            white-space: nowrap;
            animation: text-reveal 1.5s cubic-bezier(0.77, 0, 0.175, 1) forwards;
            animation-delay: 0.2s; 
            opacity: 0;
        }

        @keyframes text-reveal {
            0% {
                transform: translateY(100%);
                opacity: 0;
            }
            100% {
                transform: translateY(0);
                opacity: 1;
            }
        }
    </style>
</head>
<body class="bg-gray-100 min-h-screen flex items-center justify-center p-4">

    <div id="splash-screen" 
         class="fixed inset-0 z-50 flex items-center justify-center transition-opacity duration-500">
        <h2 class="text-white text-5xl font-extrabold tracking-wider">
            <span class="splash-text"> 🛍️ Welcome to Online Shopping</span>
        </h2>
    </div>

    <div id="main-content" class="w-full max-w-md hidden">
        <!-- Simple Centered Card Container (Original Content) -->
        <div class="bg-white p-10 md:p-16 rounded-xl shadow-2xl w-full text-center">
            <h1 class="text-4xl font-extrabold text-gray-900 mb-4">
                🛍️ Welcome to Online Shopping
            </h1>
            
            <p class="text-gray-600 mb-8 text-lg">
                Please sign up or login to continue your experience.
            </p>

            <div class="space-y-4">
                <a href="SignUp.jsp" 
                   class="block w-full py-3 px-6 bg-blue-600 text-white font-semibold rounded-lg shadow-md hover:bg-blue-700 transition duration-150 ease-in-out">
                    Sign Up
                </a>
                
                <p class="text-sm text-gray-500 pt-2">
                    Already registered?
                </p>

                <a href="login.jsp" 
                   class="block w-full py-3 px-6 bg-gray-200 text-gray-800 font-semibold rounded-lg shadow-md hover:bg-gray-300 transition duration-150 ease-in-out">
                    Login
                </a>
            </div>
        </div>
    </div>
    
 
    <script>
        document.addEventListener('DOMContentLoaded', () => {
            const splash = document.getElementById('splash-screen');
            const main = document.getElementById('main-content');
            
            // Wait 3000 milliseconds (3 seconds)
            setTimeout(() => {
                // 1. Start the fade-out of the splash screen
                splash.classList.add('opacity-0');

                // 2. Wait for the CSS transition (0.5s) to finish
                splash.addEventListener('transitionend', () => {
                    // 3. Hide the splash screen completely and show main content
                    splash.classList.add('hidden');
                    main.classList.remove('hidden');
                }, { once: true });

            }, 3000); 
        });
    </script>

</body>
</html>
