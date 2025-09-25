<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Admin Dashboard - ProjectHub</title>
  <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gradient-to-b from-gray-900 via-gray-800 to-gray-900 text-gray-100 min-h-screen flex flex-col">

  <%@ include file="admin_navbar.jsp" %>
  
  <!-- Main Content -->
  <main class="flex-grow container mx-auto p-6">
    <h2 class="text-3xl font-bold text-teal-400 mb-6 text-center">Welcome, Admin!</h2>

    <div class="grid grid-cols-1 md:grid-cols-2 gap-6">

      <!-- Add Project -->
      <a href="add_project.jsp" class="bg-gray-700 p-5 rounded-xl shadow hover:shadow-lg transition transform hover:-translate-y-1 flex flex-col items-center text-center">
        <svg class="w-10 h-10 mb-2 text-green-400" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" d="M12 4v16m8-8H4"/>
        </svg>
        <h3 class="font-semibold text-lg mb-1 text-teal-300">Add New Project</h3>
        <p class="text-gray-400 text-sm">Upload and share a new project.</p>
      </a>

      <!-- View Projects -->
      <a href="<%= application.getContextPath() %>/ViewProjectsServlet" class="bg-gray-700 p-5 rounded-xl shadow hover:shadow-lg transition transform hover:-translate-y-1 flex flex-col items-center text-center">
        <svg class="w-10 h-10 mb-2 text-yellow-400" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" d="M15 12H9m12 0a9 9 0 11-18 0 9 9 0 0118 0z"/>
        </svg>
        <h3 class="font-semibold text-lg mb-1 text-teal-300">View / Edit Projects</h3>
        <p class="text-gray-400 text-sm">Update or remove projects.</p>
      </a>

      <!-- Send Email -->
      <a href="<%= application.getContextPath() %>/GetDownloadRequestsServlet" class="bg-gray-700 p-5 rounded-xl shadow hover:shadow-lg transition transform hover:-translate-y-1 flex flex-col items-center text-center">
        <svg class="w-10 h-10 mb-2 text-blue-400" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" d="M16 12H8m8-4H8m8 8H8"/>
        </svg>
        <h3 class="font-semibold text-lg mb-1 text-teal-300">Send Email</h3>
        <p class="text-gray-400 text-sm">Email users or share projects.</p>
      </a>
      
      <!-- Logout -->
      <a href="javascript:void(0);" onclick="showLogoutModal()"
   class="bg-gray-700 p-5 rounded-xl shadow hover:shadow-lg transition transform hover:-translate-y-1 flex flex-col items-center text-center">
  <svg class="w-10 h-10 mb-2 text-red-400" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
    <path stroke-linecap="round" stroke-linejoin="round" d="M17 16l4-4m0 0l-4-4m4 4H7"></path>
  </svg>
  <h3 class="font-semibold text-lg mb-1 text-red-400">Logout</h3>
  <p class="text-gray-400 text-sm">Log out from your account.</p>
</a>
      
<!-- Modal -->
<div id="logoutModal" class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center hidden z-50">
  <div class="bg-gray-800 rounded-xl shadow-xl p-6 w-80 text-center">
    <h3 class="text-xl font-semibold text-red-400 mb-4">Confirm Logout</h3>
    <p class="text-gray-300 mb-6">Are you sure you want to logout?</p>
    <div class="flex justify-center gap-4">
      <button onclick="hideLogoutModal()" class="bg-gray-600 hover:bg-gray-500 text-white px-4 py-2 rounded-md transition">Cancel</button>
      <a href="<%= application.getContextPath() %>/AdminLogoutServlet" class="bg-red-500 hover:bg-red-600 text-white px-4 py-2 rounded-md transition">Logout</a>
    </div>
  </div>
</div>

<!-- Modal -->
    </div>
  </main>

  <!-- Footer -->
  <footer class="bg-gray-800 text-gray-500 text-center py-3">
    © 2025 ProjectHub Admin Panel. All rights reserved.
  </footer>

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
