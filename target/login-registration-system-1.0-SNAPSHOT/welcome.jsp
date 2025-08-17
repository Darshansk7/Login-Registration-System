<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Welcome - Registration System</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <script>
        tailwind.config = {
            darkMode: 'class'
        };
    </script>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
</head>
<body class="min-h-screen flex items-center justify-center bg-gray-100 dark:bg-gray-900 transition-colors duration-300">
    <div class="w-full max-w-md p-8 bg-white dark:bg-gray-800 rounded-lg shadow-lg text-center">
        <div class="flex justify-between items-center mb-6">
            <h2 class="text-2xl font-bold text-gray-900 dark:text-white">Welcome, <%= session.getAttribute("username") %>!</h2>
            <button onclick="toggleDarkMode()" class="text-gray-600 dark:text-gray-300 hover:text-gray-800 dark:hover:text-white" aria-label="Toggle dark mode">
                <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 3v1m0 16v1m9-9h-1M4 12H3m15.364 6.364l-.707-.707M6.343 6.343l-.707-.707m12.728 0l-.707.707M6.343 17.657l-.707.707M16 12a4 4 0 11-8 0 4 4 0 018 0z" />
                </svg>
            </button>
        </div>
        <p class="text-gray-600 dark:text-gray-300 mb-6">You are now logged in.</p>

        <!-- Calculator Form -->
        <h3 class="text-xl font-semibold text-gray-900 dark:text-white mb-4">Simple Calculator</h3>
        <form action="CalculatorServlet" method="post" class="space-y-4" id="calculator-form">
            <div class="grid grid-cols-1 gap-4">
                <div>
                    <label for="number1" class="block text-sm font-medium text-gray-700 dark:text-gray-300">Number 1</label>
                    <input type="text" id="number1" name="number1" required
                           class="w-full px-4 py-2 border rounded-lg text-gray-900 dark:text-white bg-gray-50 dark:bg-gray-700 border-gray-300 dark:border-gray-600 focus:outline-none focus:ring-2 focus:ring-blue-500 transition-colors"
                           aria-describedby="number1-error">
                    <p id="number1-error" class="text-red-600 dark:text-red-400 text-sm hidden">Please enter a valid number</p>
                </div>
                <div>
                    <label for="number2" class="block text-sm font-medium text-gray-700 dark:text-gray-300">Number 2</label>
                    <input type="text" id="number2" name="number2" required
                           class="w-full px-4 py-2 border rounded-lg text-gray-900 dark:text-white bg-gray-50 dark:bg-gray-700 border-gray-300 dark:border-gray-600 focus:outline-none focus:ring-2 focus:ring-blue-500 transition-colors"
                           aria-describedby="number2-error">
                    <p id="number2-error" class="text-red-600 dark:text-red-400 text-sm hidden">Please enter a valid number</p>
                </div>
                <div>
                    <label for="operation" class="block text-sm font-medium text-gray-700 dark:text-gray-300">Operation</label>
                    <select id="operation" name="operation"
                            class="w-full px-4 py-2 border rounded-lg text-gray-900 dark:text-white bg-gray-50 dark:bg-gray-700 border-gray-300 dark:border-gray-600 focus:outline-none focus:ring-2 focus:ring-blue-500 transition-colors">
                        <option value="add">Add</option>
                        <option value="subtract">Subtract</option>
                        <option value="multiply">Multiply</option>
                        <option value="divide">Divide</option>
                    </select>
                </div>
            </div>
            <button type="submit" id="calculate-button"
                    class="btn-hover w-full px-4 py-2 bg-gradient-to-r from-blue-500 to-blue-700 text-white rounded-lg hover:from-blue-600 hover:to-blue-800 transition-all duration-300 disabled:opacity-50 disabled:cursor-not-allowed"
                    disabled>Calculate</button>
        </form>

        <!-- Result Display -->
        <% String result = request.getParameter("result"); %>
        <% if (result != null) { %>
            <p class="mt-4 text-lg font-medium animate-fade-in <%= result.startsWith("Error") ? "text-red-600 dark:text-red-400" : "text-green-600 dark:text-green-400" %>">
                Result: <%= result %>
            </p>
        <% } %>

        <!-- Logout Form -->
        <form action="LogoutServlet" method="post" class="mt-6">
            <button type="submit" class="btn-hover w-full px-4 py-2 bg-red-600 text-white rounded-md hover:bg-red-700 transition-colors">Logout</button>
        </form>
    </div>
    <script>
        function toggleDarkMode() {
            console.log("Toggling dark mode");
            document.documentElement.classList.toggle('dark');
            localStorage.setItem('theme', document.documentElement.classList.contains('dark') ? 'dark' : 'light');
        }
        window.onload = () => {
            console.log("Checking saved theme");
            if (localStorage.getItem('theme') === 'dark') {
                document.documentElement.classList.add('dark');
            }
            // Calculator input validation
            const form = document.getElementById('calculator-form');
            const number1Input = document.getElementById('number1');
            const number2Input = document.getElementById('number2');
            const number1Error = document.getElementById('number1-error');
            const number2Error = document.getElementById('number2-error');
            const calculateButton = document.getElementById('calculate-button');

            function validateInput(input, errorElement) {
                const value = input.value.trim();
                const isValid = !isNaN(value) && value !== '';
                errorElement.classList.toggle('hidden', isValid);
                return isValid;
            }

            function updateButtonState() {
                const isValid = validateInput(number1Input, number1Error) && validateInput(number2Input, number2Error);
                calculateButton.disabled = !isValid;
            }

            number1Input.addEventListener('input', updateButtonState);
            number2Input.addEventListener('input', updateButtonState);
            form.addEventListener('submit', (e) => {
                if (!validateInput(number1Input, number1Error) || !validateInput(number2Input, number2Error)) {
                    e.preventDefault();
                }
            });
        };
    </script>
    <style>
        @keyframes fade-in {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }
        .animate-fade-in {
            animation: fade-in 0.5s ease-out;
        }
    </style>
</body>
</html>
