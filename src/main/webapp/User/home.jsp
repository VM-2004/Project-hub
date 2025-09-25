<%@ page import="dao.UserDao" %>

<%@ page import="java.lang.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>ProjectHub - User Dashboard</title>
  <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gradient-to-b from-gray-900 via-gray-800 to-gray-900 text-gray-100 min-h-screen flex flex-col">

  <!-- Navbar -->
  <%@include file="user_navbar.jsp" %>
  
  <!-- Hero / Welcome Section -->
  <main class="flex-grow flex items-center justify-center">
    <div class="max-w-3xl w-full mx-4 p-8 bg-gray-800 rounded-2xl shadow-2xl text-center">
	
	<%
    Integer userId = (Integer) session.getAttribute("userId");
    String userName = "User";
    if (userId != null) {
        try {
            userName = UserDao.getLoggedInUserName(userId);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
%>

      <h2 class="text-4xl font-extrabold mb-3 text-teal-400">Welcome, <%= userName %>!</h2>

      <p class="text-gray-300 mb-6">Discover, explore, and download ready-to-use academic projects for your portfolio or study. Your journey to better projects starts here.</p>

      <div class="flex justify-center gap-4 mb-8">
        <a href="<%= application.getContextPath() %>/ViewProjectServlet" class="bg-teal-500 hover:bg-teal-600 text-white font-medium px-6 py-2 rounded-full shadow-md transition transform hover:-translate-y-0.5">Download Projects</a>
      </div>

      <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
        <div class="bg-gray-700 p-5 rounded-xl shadow hover:shadow-lg transition">
          <h3 class="font-semibold text-lg mb-3 text-teal-300">Recent Downloads</h3>
          <ul class="text-gray-300 text-sm space-y-2">
            <li class="hover:underline cursor-pointer">Project Management System.zip</li>
            <li class="hover:underline cursor-pointer">Online Library.zip</li>
          </ul>
        </div>
        <div class="bg-gray-700 p-5 rounded-xl shadow hover:shadow-lg transition">
          <h3 class="font-semibold text-lg mb-3 text-teal-300">Trending Projects</h3>
          <ul class="text-gray-300 text-sm space-y-2">
            <li class="hover:underline cursor-pointer">E-commerce Website</li>
            <li class="hover:underline cursor-pointer">Chat App</li>
            <li class="hover:underline cursor-pointer">Student Portal</li>
          </ul>
        </div>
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