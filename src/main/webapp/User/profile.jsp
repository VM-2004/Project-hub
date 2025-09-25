<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>ProjectHub - User Profile</title>
  <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gradient-to-b from-gray-900 via-gray-800 to-gray-900 text-gray-100 min-h-screen flex flex-col">

  <!-- Navbar -->
  <%@include file="user_navbar.jsp" %>

<%-- Profile Show success or error message if any --%>
      <c:if test="${not empty successMsg}">
        <p class="text-green-400 text-center mt-8">${successMsg}</p>
      </c:if>
      <c:if test="${not empty errorMsg}">
        <p class="text-red-400 text-center mt-8">${errorMsg}</p>
      </c:if>
  <!-- Main Content -->
  <main class="flex-grow flex items-center justify-center p-4">
    <div class="bg-gray-800 rounded-2xl shadow-2xl p-8 w-full max-w-3xl">

      <!-- Profile top section -->
      <div class="flex flex-col md:flex-row items-center md:items-start mb-8 space-y-4 md:space-y-0 md:space-x-6">
        <!-- Avatar -->
        <div class="flex-shrink-0">
          <img src="../Components/pro.png" alt="User Avatar" class="w-28 h-28 md:w-32 md:h-32 rounded-full border-4 border-teal-500 shadow-md object-cover">
        </div>

        <!-- Info -->
        <div class="flex-grow text-center md:text-left">
          <h2 class="text-3xl font-bold text-teal-400 mb-1">
            <c:out value="${sessionScope.currentUser.name}" default="User Name"/>
          </h2>
          <p class="text-gray-400 mb-4">
            <c:out value="${sessionScope.currentUser.email}" default="user@example.com"/>
          </p>
          <a href="edit_profile.jsp" class="inline-block bg-teal-500 hover:bg-teal-600 text-white px-5 py-2 rounded-full shadow-md transition transform hover:-translate-y-0.5">Edit Profile</a>
        </div>
      </div>

      <!-- Activity log -->
      <div>
        <h3 class="text-xl font-semibold text-teal-300 mb-3">Recent Activity</h3>
        <ul class="space-y-2 text-gray-300 text-sm">
          <li class="bg-gray-700 p-3 rounded-lg hover:bg-gray-600 transition">Downloaded: Project Management System.zip</li>
          <li class="bg-gray-700 p-3 rounded-lg hover:bg-gray-600 transition">Downloaded: Online Library.zip</li>
          <li class="bg-gray-700 p-3 rounded-lg hover:bg-gray-600 transition">Updated profile information</li>
        </ul>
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
