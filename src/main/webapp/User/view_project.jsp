<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="java.net.URLEncoder, model.Project" %> <!-- Adjust the package if different -->
<%
    Integer userId = (Integer) session.getAttribute("userId");
    if (userId == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>ProjectHub - View Projects</title>
  <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gradient-to-b from-gray-900 via-gray-800 to-gray-900 text-gray-100 min-h-screen flex flex-col">

  <!-- Navbar -->
  <%@ include file="user_navbar.jsp" %>
  
  <!-- Main Content -->
  <main class="flex-grow p-6">
    <div class="max-w-6xl mx-auto">
      <h2 class="text-3xl font-bold text-teal-400 mb-6 text-center">Available Projects</h2>
      
      <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-6">
        <c:forEach var="project" items="${projects}">
          <div class="bg-gray-800 rounded-xl shadow hover:shadow-lg transition p-5 flex flex-col justify-between">
            <div>
              <h3 class="text-xl font-semibold text-teal-300 mb-2">
                ${project.title}
              </h3>
              <p class="text-gray-400 text-sm mb-4">
                ${project.description}
              </p>
            </div>
            <%
                // Cast the project variable to Project type
                Project proj = (Project) pageContext.findAttribute("project");
                String projectTitle = (proj != null && proj.getTitle() != null) ? proj.getTitle() : "";
                String encodedTitle = URLEncoder.encode(projectTitle, "UTF-8");
            %>
            <a href="<%= application.getContextPath() %>/RequestDownloadServlet?projectId=${project.id}&projectTitle=<%= encodedTitle %>&userId=${sessionScope.userId}"
               class="bg-teal-500 hover:bg-teal-600 text-white text-center py-2 rounded-md mt-auto">
              Request Download
            </a>
          </div>
        </c:forEach>
      </div>

      <%
    String successMessage = (String) session.getAttribute("successMessage");
    if (successMessage != null) {
        // Remove immediately after fetching, so it shows only once
        session.removeAttribute("successMessage");
        String color = successMessage.contains("Failed") ? "red" : "green";
		%>
		    <p class="text-<%= color %>-400 text-center mt-6"><%= successMessage %>
		    <a class="text-white ms-2 font-semibold underline underline-offset-4" href="<%= application.getContextPath() %>/ViewProjectServlet">Go to the back and get more projects</a>
		    </p>
		<%
		    }
		%>

      <c:if test="${empty projects}">
        <p class="text-gray-400 text-center mt-6">No projects available at the moment.</p>
      </c:if>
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
        <a href="./LogoutServlet" class="bg-red-500 hover:bg-red-600 text-white px-4 py-2 rounded-md transition">Logout</a>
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