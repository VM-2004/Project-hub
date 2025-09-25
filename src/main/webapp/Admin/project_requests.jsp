<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="java.text.SimpleDateFormat, java.util.Date" %>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>ProjectHub - Admin Requests</title>
  <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gradient-to-b from-gray-900 via-gray-800 to-gray-900 text-gray-100 min-h-screen flex flex-col">

  <!-- Navbar -->
  <%@ include file="admin_navbar.jsp" %>
  
  <!-- Main Content -->
  <main class="flex-grow p-6">
    <div class="max-w-6xl mx-auto">
      <h2 class="text-3xl font-bold text-teal-400 mb-6 text-center">Download Requests</h2>
      <%
          SimpleDateFormat sdf = new SimpleDateFormat("hh:mm a z, EEEE, MMMM dd, yyyy");
          String currentDateTime = sdf.format(new Date());
      %>
      <p class="text-gray-400 text-center mb-4">Current Date and Time: <%= currentDateTime %></p>
      
      <%
    String successMessage = (String) session.getAttribute("successMessage");
    if (successMessage != null) {
        // Remove immediately after fetching, so it shows only once
        session.removeAttribute("successMessage");
        String color = successMessage.contains("Failed") ? "red" : "green";
	%>
	    <p class="text-<%= color %>-400 text-center mt-5 mb-5"><%= successMessage %>
	    	<a class="text-white ms-2 font-semibold underline underline-offset-4" href="<%= application.getContextPath() %>/GetDownloadRequestsServlet">Go to back at download requests page</a>
	    </p>
	<%
	    }
	%>
      
      <div class="overflow-x-auto">
        <table class="w-full text-left bg-gray-800 rounded-xl">
          <thead class="bg-gray-700">
            <tr>
              <th class="p-3">Request ID</th>
              <th class="p-3">User ID</th>
              <th class="p-3">Project ID</th>
              <th class="p-3">Project Title</th>
              <th class="p-3">Requested At</th>
              <th class="p-3">Action</th>
            </tr>
          </thead>
          <tbody>
            <c:forEach var="request" items="${downloadRequests}">
              <tr class="border-b border-gray-700">
                <td class="p-3">${request.id}</td>
                <td class="p-3">${request.userId}</td>
                <td class="p-3">${request.projectId}</td>
                <td class="p-3">${request.projectTitle}</td>
                <td class="p-3">${request.requestedAt}</td>
                <td class="p-3">
                  <button onclick="startLoader(this)"
        data-href="<%= application.getContextPath() %>/ApproveDownloadServlet?id=${request.id}"
        class="bg-teal-500 hover:bg-teal-600 text-white py-1 px-2 rounded-md flex items-center justify-center">
  <span class="btn-text">Approve</span>
  <svg class="hidden loader ml-2 w-4 h-4 text-white animate-spin" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24">
    <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
    <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8v4l3-3-3-3v4a8 8 0 00-8 8h4z"></path>
  </svg>
</button>

                </td>
              </tr>
            </c:forEach>
          </tbody>
        </table>
      </div>

      <c:if test="${empty downloadRequests}">
        <p class="text-gray-400 text-center mt-6">No download requests at the moment.</p>
      </c:if>
    </div>
  </main>

  <!-- Footer -->
  <footer class="bg-gray-800 text-gray-500 text-center py-3 mt-4">
    © 2025 ProjectHub. All rights reserved.
  </footer>

<script>
  function startLoader(btn) {
    // Show loader, hide text
    btn.querySelector('.btn-text').style.display = 'none';
    btn.querySelector('.loader').classList.remove('hidden');

    // Redirect after short delay (optional, to let spinner show)
    setTimeout(() => {
      window.location.href = btn.getAttribute('data-href');
    }, 100);
  }
</script>

</body>
</html>