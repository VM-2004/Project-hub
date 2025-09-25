<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.util.*, admin.ViewProjectsServlet.Project" %>

<%
    List<Project> projects = (List<Project>) request.getAttribute("projects");
    String errorMessage = (String) request.getAttribute("errorMessage");
    String successMessage = (String) session.getAttribute("successMessage");
    if (successMessage != null) {
        session.removeAttribute("successMessage"); // Clear the message after displaying
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>All Projects - Admin Panel</title>
  <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gradient-to-b from-gray-900 via-gray-800 to-gray-900 text-gray-100 min-h-screen flex flex-col">

  <%-- Navbar include (check path) --%>
  <%@ include file="admin_navbar.jsp" %>

  <main class="flex-grow container mx-auto px-4 py-8">
    <h2 class="text-3xl font-bold text-teal-400 mb-6 text-center">All Projects</h2>

    <% if (errorMessage != null) { %>
      <div class="mb-4 px-4 py-2 bg-red-700 text-red-100 font-semibold rounded text-center">
        <%= errorMessage %>
      </div>
    <% } %>
    
    <% if (successMessage != null) { %>
      <div class="mb-4 px-4 py-2 bg-green-700 text-green-100 font-semibold rounded text-center">
        <%= successMessage %>
      </div>
    <% } %>

    <div class="overflow-x-auto">
      <table class="min-w-full bg-gray-700 rounded-xl overflow-hidden shadow">
        <thead class="bg-gray-800 text-teal-300">
          <tr>
            <th class="px-4 py-3 text-left">#</th>
            <th class="px-4 py-3 text-left">Project Name</th>
            <th class="px-4 py-3 text-left">Category</th>
            <th class="px-4 py-3 text-left">Date Added</th>
            <th class="px-4 py-3 text-left">Actions</th>
          </tr>
        </thead>
        <tbody class="text-gray-200">
        <%
            if (projects != null && !projects.isEmpty()) {
                for (Project p : projects) {
        %>
          <tr class="hover:bg-gray-600 transition">
            <td class="px-4 py-3"><%= p.getId() %></td>
            <td class="px-4 py-3 flex items-center space-x-2">
              <svg class="w-5 h-5 text-indigo-400" fill="currentColor" viewBox="0 0 320 512">
                <path d="M310.6 246.6L173.1 9.4c-3-5-10.2-5-13.1 0L9.4 246.6c-3.1 5.3 1 11.8 6.6 11.8h103.7v243
                         c0 6.6 7.6 10.4 12.9 7.1l85.6-54c5.3-3.3 5.3-11 0-14.3l-85.6-54c-5.3-3.3-12.9.6-12.9 7.1v98.2H17.9
                         c-5.6 0-9.7-6.5-6.6-11.8z"/>
              </svg>
              <span><%= p.getTitle() %></span>
            </td>
            <td class="px-4 py-3"><%= p.getCategory() %></td>
            <td class="px-4 py-3"><%= p.getDateAdded() %></td>
            <td class="px-4 py-3 flex space-x-3">
              <a href="<%= request.getContextPath() %>/EditProjectServlet?id=<%= p.getId() %>" 
                 class="text-green-400 hover:underline">Edit</a>
              <a href="<%= request.getContextPath() %>/DeleteProjectServlet?id=<%= p.getId() %>" 
                 class="text-red-400 hover:underline">Delete</a>
            </td>
          </tr>
        <%
                }
            } else {
        %>
          <tr>
            <td colspan="5" class="text-center py-4">No projects found.</td>
          </tr>
        <% } %>
        </tbody>
      </table>
    </div>
  </main>

  <footer class="bg-gray-800 text-gray-500 text-center py-3">
    © 2025 ProjectHub Admin Panel. All rights reserved.
  </footer>
</body>
</html>