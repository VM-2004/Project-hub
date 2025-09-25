<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>ProjectHub - Cart</title>
  <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gradient-to-b from-gray-900 via-gray-800 to-gray-900 text-gray-100 min-h-screen flex flex-col">

  <!-- Navbar -->
  <%@include file="user_navbar.jsp" %>
  
  <!-- Main Content -->
  <main class="flex-grow p-6">
    <div class="max-w-4xl mx-auto">
      <h2 class="text-3xl font-bold text-teal-400 mb-6 text-center">My Cart</h2>
      
      <!-- Cart items -->
      <div class="space-y-4 mb-8">
        <!-- Cart Item -->
        <div class="bg-gray-800 rounded-xl shadow p-4 flex flex-col md:flex-row md:items-center md:justify-between">
          <div>
            <h3 class="text-lg font-semibold text-teal-300">Library Management System</h3>
            <p class="text-gray-400 text-sm">Simple system to manage books & members.</p>
          </div>
          <div class="flex mt-2 md:mt-0 space-x-2">
            <a href="#" class="bg-teal-500 hover:bg-teal-600 text-white px-4 py-1 rounded-full transition">Download</a>
            <button class="bg-red-500 hover:bg-red-600 text-white px-4 py-1 rounded-full transition">Remove</button>
          </div>
        </div>

        <!-- Cart Item -->
        <div class="bg-gray-800 rounded-xl shadow p-4 flex flex-col md:flex-row md:items-center md:justify-between">
          <div>
            <h3 class="text-lg font-semibold text-teal-300">Online Shopping Cart</h3>
            <p class="text-gray-400 text-sm">Basic e-commerce shopping cart system.</p>
          </div>
          <div class="flex mt-2 md:mt-0 space-x-2">
            <a href="#" class="bg-teal-500 hover:bg-teal-600 text-white px-4 py-1 rounded-full transition">Download</a>
            <button class="bg-red-500 hover:bg-red-600 text-white px-4 py-1 rounded-full transition">Remove</button>
          </div>
        </div>
      </div>

      <!-- Summary & download all -->
      <div class="bg-gray-800 rounded-xl shadow p-4 flex flex-col md:flex-row md:items-center md:justify-between">
        <p class="text-gray-300 mb-3 md:mb-0">Total Projects: <span class="text-teal-400 font-semibold">2</span></p>
        <a href="#" class="bg-teal-500 hover:bg-teal-600 text-white px-6 py-2 rounded-full shadow-md transition transform hover:-translate-y-0.5">Download All</a>
      </div>
    </div>
  </main>

  <!-- Footer -->
  <footer class="bg-gray-800 text-gray-500 text-center py-3 mt-4">
    © 2025 ProjectHub. All rights reserved.
  </footer>
  
  <!-- Logout Modal (hidden by default) -->
<div id="logoutModal" class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center hidden z-50">
  <div class="bg-gray-800 rounded-xl shadow-xl p-6 w-80 text-center">
    <h3 class="text-xl font-semibold text-teal-400 mb-4">Confirm Logout</h3>
    <p class="text-gray-300 mb-6">Are you sure you want to logout?</p>
    <div class="flex justify-center gap-4">
      <button onclick="hideLogoutModal()" class="bg-gray-600 hover:bg-gray-500 text-white px-4 py-2 rounded-md transition">Cancel</button>
      <a href="logout.jsp" class="bg-red-500 hover:bg-red-600 text-white px-4 py-2 rounded-md transition">Logout</a>
    </div>
  </div>
</div>

<script>
  function showLogoutModal() {
    document.getElementById('logoutModal').classList.remove('hidden');
  }
  function hideLogoutModal() {
    document.getElementById('logoutModal').classList.add('hidden');
  }
</script>

</body>
</html>
