<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%
    String message = (String) request.getAttribute("message");
    String messageType = (String) request.getAttribute("messageType");
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Add New Project - Admin Panel</title>
  <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gradient-to-b from-gray-900 via-gray-800 to-gray-900 text-gray-100 min-h-screen flex flex-col">

  <%@ include file="admin_navbar.jsp" %>
  
  <main class="flex-grow container mx-auto px-4 py-8">
    <div class="flex items-center justify-center mb-6">
      <svg class="w-8 h-8 text-teal-400 mr-2" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
        <path stroke-linecap="round" stroke-linejoin="round" d="M12 4v16m8-8H4" />
      </svg>
      <h2 class="text-3xl font-bold text-teal-400">Add New Project</h2>
    </div>

    <% if (message != null && !message.isEmpty()) { %>
      <div class="mb-4 px-4 py-2 rounded text-center font-semibold
          <%= "success".equals(messageType) ? "bg-green-700 text-green-100" : "bg-red-700 text-red-100" %>">
        <%= message %>
      </div>
    <% } %>

    <form action="<%= request.getContextPath() %>/AddProjectServlet" method="post" enctype="multipart/form-data"
          class="max-w-2xl mx-auto bg-gray-800 rounded-2xl shadow-xl p-8 space-y-6">

      <!-- Project Name -->
      <div>
        <label for="title" class="block mb-2 text-sm font-medium text-teal-300">Project Name</label>
        <input type="text" id="title" name="title" required placeholder="Enter project name"
               class="w-full px-4 py-2 bg-gray-700 rounded-lg border border-gray-600 focus:outline-none focus:border-teal-400">
      </div>

      <!-- Description -->
      <div>
        <label for="description" class="block mb-2 text-sm font-medium text-teal-300">Description</label>
        <textarea id="description" name="description" rows="4" required placeholder="Enter short description"
                  class="w-full px-4 py-2 bg-gray-700 rounded-lg border border-gray-600 focus:outline-none focus:border-teal-400"></textarea>
      </div>

      <!-- Category -->
      <div>
        <label for="category" class="block mb-2 text-sm font-medium text-teal-300">Category</label>
        <select id="category" name="category" required
                class="w-full px-4 py-2 bg-gray-700 rounded-lg border border-gray-600 focus:outline-none focus:border-teal-400">
          <option value="">Select category</option>
          <option value="Web Development">Web Development</option>
          <option value="Machine Learning">Machine Learning</option>
          <option value="Mobile App">Mobile App</option>
          <option value="Java Projects">Java Projects</option>
          <option value="Others">Others</option>
        </select>
      </div>

      <!-- Upload ZIP file (optional) -->
      <div>
        <label for="zipFile" class="block mb-2 text-sm font-medium text-teal-300">Attach ZIP file (optional)</label>
        <input type="file" id="zipFile" name="zipFile"
               class="w-full px-4 py-2 bg-gray-700 rounded-lg border border-gray-600 focus:outline-none focus:border-teal-400">
      </div>

      <!-- Submit button -->
      <div class="text-center">
        <button type="submit"
                class="bg-teal-500 hover:bg-teal-600 text-white font-semibold px-6 py-2 rounded-full shadow-md transition transform hover:-translate-y-0.5">
          Add Project
        </button>
      </div>
    </form>
  </main>

  <footer class="bg-gray-800 text-gray-500 text-center py-3 mt-4">
    © 2025 ProjectHub Admin Panel. All rights reserved.
  </footer>

</body>
</html>
