<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Download Logs - Admin Panel</title>
  <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gradient-to-b from-gray-900 via-gray-800 to-gray-900 text-gray-100 min-h-screen flex flex-col">

  <%@ include file="admin_navbar.jsp" %>
  
  <!-- Main Content -->
  <main class="flex-grow container mx-auto px-4 py-8">
    <div class="flex items-center justify-center mb-6">
      <svg class="w-8 h-8 text-teal-400 mr-2" fill="none" stroke="currentColor" stroke-width="2"
           viewBox="0 0 24 24">
        <path stroke-linecap="round" stroke-linejoin="round" d="M12 4v12m0 0l3-3m-3 3l-3-3"/>
      </svg>
      <h2 class="text-3xl font-bold text-teal-400">Download Logs</h2>
    </div>

    <div class="overflow-x-auto rounded-lg shadow-lg">
      <table class="min-w-full bg-gray-800">
        <thead>
          <tr class="text-left text-teal-300 uppercase text-sm border-b border-gray-600">
            <th class="px-4 py-3">#</th>
            <th class="px-4 py-3">User Email</th>
            <th class="px-4 py-3">Project Name</th>
            <th class="px-4 py-3">Date & Time</th>
          </tr>
        </thead>
        <tbody class="text-gray-300 divide-y divide-gray-700">
          <tr class="hover:bg-gray-700">
            <td class="px-4 py-2">1</td>
            <td class="px-4 py-2">user1@example.com</td>
            <td class="px-4 py-2">E-commerce Website</td>
            <td class="px-4 py-2">2025-07-21 14:23</td>
          </tr>
          <tr class="hover:bg-gray-700">
            <td class="px-4 py-2">2</td>
            <td class="px-4 py-2">user2@example.com</td>
            <td class="px-4 py-2">Chat App</td>
            <td class="px-4 py-2">2025-07-20 11:10</td>
          </tr>
          <tr class="hover:bg-gray-700">
            <td class="px-4 py-2">3</td>
            <td class="px-4 py-2">user3@example.com</td>
            <td class="px-4 py-2">Student Portal</td>
            <td class="px-4 py-2">2025-07-19 09:45</td>
          </tr>
          <!-- You can replace with dynamic logs using JSP / JSTL -->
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
