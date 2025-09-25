<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>ProjectHub - Edit Profile</title>
  <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gradient-to-b from-gray-900 via-gray-800 to-gray-900 text-gray-100 min-h-screen flex flex-col">

  <!-- Navbar -->
  <%@ include file="user_navbar.jsp" %>

  <!-- Main Content -->
  <main class="flex-grow flex items-center justify-center p-4">
    <div class="bg-gray-800 rounded-2xl shadow-2xl p-8 w-full max-w-md">

      <h2 class="text-3xl font-bold text-teal-400 mb-6 text-center">Edit Profile</h2>

      <form action="${pageContext.request.contextPath}/UpdateProfileServlet" method="post" class="space-y-4">
        <div>
          <label class="block mb-1 text-sm text-gray-300">Full Name</label>
          <input type="text" name="name" value="${sessionScope.currentUser.name}" placeholder="John Doe"
            class="w-full px-4 py-2 bg-gray-700 rounded-lg focus:outline-none focus:ring-2 focus:ring-teal-500 transition" required>
        </div>

        <div>
          <label class="block mb-1 text-sm text-gray-300">Email Address</label>
          <input type="email" name="email" value="${sessionScope.currentUser.email}" placeholder="john@example.com"
            class="w-full px-4 py-2 bg-gray-700 rounded-lg focus:outline-none focus:ring-2 focus:ring-teal-500 transition" required>
        </div>

        <div>
          <label class="block mb-1 text-sm text-gray-300">New Password (leave blank to keep existing)</label>
          <input type="password" name="password" placeholder="********"
            class="w-full px-4 py-2 bg-gray-700 rounded-lg focus:outline-none focus:ring-2 focus:ring-teal-500 transition">
        </div>

        <button type="submit"
          class="w-full bg-teal-500 hover:bg-teal-600 text-white font-medium py-2 rounded-lg shadow-md transition transform hover:-translate-y-0.5">
          Save Changes
        </button>
      </form>
    </div>
  </main>

  <!-- Footer -->
  <footer class="bg-gray-800 text-gray-500 text-center py-3 mt-4">
    © 2025 ProjectHub. All rights reserved.
  </footer>

  <!-- Logout Modal -->
  <div id="logoutModal" class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center hidden z-50">
    <div class="bg-gray-800 rounded-xl shadow-xl p-6 w-80 text-center">
      <h3 class="text-xl font-semibold text-teal-400 mb-4">Confirm Logout</h3>
      <p class="text-gray-300 mb-6">Are you sure you want to logout?</p>
      <div class="flex justify-center gap-4">
        <button onclick="hideLogoutModal()" class="bg-gray-600 hover:bg-gray-500 text-white px-4 py-2 rounded-md transition">Cancel</button>
        <a href="${pageContext.request.contextPath}/LogoutServlet" class="bg-red-500 hover:bg-red-600 text-white px-4 py-2 rounded-md transition">Logout</a>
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
