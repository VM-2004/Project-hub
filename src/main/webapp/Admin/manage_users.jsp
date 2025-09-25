<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Manage Users - Admin Panel</title>
<script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gradient-to-b from-gray-900 via-gray-800 to-gray-900 text-gray-100 min-h-screen flex flex-col">

<%@ include file="admin_navbar.jsp" %>

<!-- Main Content -->
<main class="flex-grow container mx-auto p-6">
  <h2 class="text-3xl font-bold text-teal-400 mb-6">Manage Users</h2>

  <div class="overflow-x-auto rounded-xl shadow-lg">
    <table class="min-w-full bg-gray-800">
      <thead>
        <tr class="text-teal-300 text-left">
          <th class="py-3 px-4">#</th>
          <th class="py-3 px-4">Name</th>
          <th class="py-3 px-4">Email</th>
          <th class="py-3 px-4">Assigned Projects</th>
          <th class="py-3 px-4 text-center">Actions</th>
        </tr>
      </thead>
      <tbody class="text-gray-300">
        <!-- Example row, replace dynamically with JSP later -->
        <tr class="hover:bg-gray-700 transition">
          <td class="py-2 px-4">1</td>
          <td class="py-2 px-4">Alice Johnson</td>
          <td class="py-2 px-4">alice@example.com</td>
          <td class="py-2 px-4">
            <ul class="list-disc list-inside space-y-1 text-sm">
              <li>Online Library</li>
              <li>Student Portal</li>
            </ul>
          </td>
          <td class="py-2 px-4 text-center space-x-2">
            <a href="view_user.jsp?id=1" class="bg-blue-500 hover:bg-blue-600 text-white px-3 py-1 rounded-full text-xs">View</a>
            <a href="delete_user.jsp?id=1" class="bg-red-500 hover:bg-red-600 text-white px-3 py-1 rounded-full text-xs">Delete</a>
          </td>
        </tr>
        <!-- Repeat more rows dynamically -->
      </tbody>
    </table>
  </div>
</main>

<!-- Footer -->
<footer class="bg-gray-800 text-gray-500 text-center py-3 mt-4">
  © 2025 ProjectHub Admin Panel. All rights reserved.
</footer>

</body>
</html>
