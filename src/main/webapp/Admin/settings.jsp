<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Settings - Admin Panel</title>
  <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gradient-to-b from-gray-900 via-gray-800 to-gray-900 text-gray-100 min-h-screen flex flex-col">

  <%@ include file="admin_navbar.jsp" %>
  
  <!-- Main Content -->
  <main class="flex-grow container mx-auto px-4 py-8">
    <div class="flex items-center justify-center mb-6">
      <!-- Pink gear icon -->
      <svg class="w-10 h-10 text-pink-400 mr-2" fill="none" stroke="currentColor" stroke-width="2"
           viewBox="0 0 24 24">
        <path stroke-linecap="round" stroke-linejoin="round"
              d="M12 1v4m0 14v4m7-7h4M1 12H5M20.83 4.93L18 7.76m0 8.48l2.83 2.83M3.17 4.93L6 7.76m0 8.48l-2.83 2.83" />
      </svg>
      <h2 class="text-3xl font-bold text-teal-400">Settings</h2>
    </div>

    <form action="UpdateSettingsServlet" method="post" class="max-w-2xl mx-auto bg-gray-800 rounded-2xl shadow-xl p-8 space-y-6">

      <!-- Admin Name -->
      <div>
        <label for="adminName" class="block mb-2 text-sm font-medium text-teal-300">Admin Name</label>
        <input type="text" id="adminName" name="adminName" placeholder="Enter your name"
               class="w-full px-4 py-2 bg-gray-700 rounded-lg border border-gray-600 focus:outline-none focus:border-teal-400">
      </div>

      <!-- Email -->
      <div>
        <label for="email" class="block mb-2 text-sm font-medium text-teal-300">Email</label>
        <input type="email" id="email" name="email" placeholder="Enter email"
               class="w-full px-4 py-2 bg-gray-700 rounded-lg border border-gray-600 focus:outline-none focus:border-teal-400">
      </div>

      <!-- Change Password -->
      <div>
        <label for="password" class="block mb-2 text-sm font-medium text-teal-300">Change Password</label>
        <input type="password" id="password" name="password" placeholder="Enter new password"
               class="w-full px-4 py-2 bg-gray-700 rounded-lg border border-gray-600 focus:outline-none focus:border-teal-400">
      </div>

      <!-- Site Title -->
      <div>
        <label for="siteTitle" class="block mb-2 text-sm font-medium text-teal-300">Site Title</label>
        <input type="text" id="siteTitle" name="siteTitle" placeholder="ProjectHub Admin Panel"
               class="w-full px-4 py-2 bg-gray-700 rounded-lg border border-gray-600 focus:outline-none focus:border-teal-400">
      </div>

      <!-- Submit Button -->
      <div class="text-center">
        <button type="submit"
                class="flex items-center justify-center bg-teal-500 hover:bg-teal-600 text-white font-semibold px-6 py-2 rounded-full shadow-md transition transform hover:-translate-y-0.5">
          Save Changes
        </button>
      </div>
    </form>
  </main>

  <!-- Footer -->
  <footer class="bg-gray-800 text-gray-500 text-center py-3 mt-4">
    © 2025 ProjectHub Admin Panel. All rights reserved.
  </footer>

</body>
</html>
