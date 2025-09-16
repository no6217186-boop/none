<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Agri Pulse Dashboard</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
</head>
<body class="bg-green-50 font-poppins">
<header class="text-center py-8 bg-green-700 text-white shadow-lg">
    <h1 class="text-3xl font-bold flex items-center justify-center gap-2">
        <span class="animate-bounce">🌱</span> Agri Pulse Dashboard
    </h1>
    <p class="mt-2 text-sm">Your Smart Farming Assistant</p>
</header>

<main class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-6 p-8">

    <!-- Weather -->
    <div class="rounded-xl shadow-lg bg-gradient-to-br from-green-400 to-green-600 text-white flex flex-col items-center justify-center h-64 p-6">
        <i class="fas fa-cloud-sun-rain text-5xl mb-4"></i>
        <h3 class="text-xl font-semibold mb-4">Weather Predictions</h3>
        <button onclick="location.href='weather'" class="bg-white text-green-700 font-semibold px-4 py-2 rounded shadow hover:bg-gray-100 transition">
            View Weather
        </button>
    </div>

    <!-- Market -->
    <div class="rounded-xl shadow-lg bg-gradient-to-br from-yellow-400 to-yellow-600 text-white flex flex-col items-center justify-center h-64 p-6">
        <i class="fas fa-dollar-sign text-5xl mb-4"></i>
        <h3 class="text-xl font-semibold mb-4">Market Rates</h3>
        <button onclick="location.href='market'" class="bg-white text-yellow-700 font-semibold px-4 py-2 rounded shadow hover:bg-gray-100 transition">
            View Market
        </button>
    </div>

    <!-- Govt Schemes -->
    <div class="rounded-xl shadow-lg bg-gradient-to-br from-blue-400 to-blue-600 text-white flex flex-col items-center justify-center h-64 p-6">
        <i class="fas fa-landmark text-5xl mb-4"></i>
        <h3 class="text-xl font-semibold mb-4">Govt Scheme Alerts</h3>
        <button onclick="location.href='schemes'" class="bg-white text-blue-700 font-semibold px-4 py-2 rounded shadow hover:bg-gray-100 transition">
            View Schemes
        </button>
    </div>

    <!-- Farm Calendar -->
    <div class="rounded-xl shadow-lg bg-gradient-to-br from-purple-400 to-purple-600 text-white flex flex-col items-center justify-center h-64 p-6">
        <i class="fas fa-calendar-check text-5xl mb-4"></i>
        <h3 class="text-xl font-semibold mb-4">Farm Calendar</h3>
        <button onclick="location.href='calendar'" class="bg-white text-purple-700 font-semibold px-4 py-2 rounded shadow hover:bg-gray-100 transition">
            View Calendar
        </button>
    </div>

</main>

<footer class="fixed bottom-0 left-0 w-full text-center p-4 bg-green-700 text-white">
  © 2025 Agri Pulse. All rights reserved.
</footer>
</body>
</html>
