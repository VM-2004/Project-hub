<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%
    // Get current page path
    String currentPage = request.getRequestURI();
    String contextPath = request.getContextPath();
%>
<!-- Navbar -->
<header class="bg-gray-800 shadow p-4 flex justify-between items-center">
  <h1 class="text-2xl font-bold text-teal-400">Admin Panel</h1>
  <nav class="space-x-6 font-semibold">
    <a href="<%= contextPath %>/Admin/dashboard.jsp" 
       class="hover:text-teal-300 <%= currentPage.endsWith("/dashboard.jsp") ? "text-teal-300" : "" %>">Dashboard</a>
    <a href="<%= contextPath %>/Admin/add_project.jsp" 
       class="hover:text-teal-300 <%= currentPage.endsWith("/add_project.jsp") ? "text-teal-300" : "" %>">Add Project</a>
    <a href="<%= contextPath %>/ViewProjectsServlet" 
       class="hover:text-teal-300 <%= currentPage.contains("ViewProjectsServlet") || currentPage.endsWith("/edit_project.jsp") ? "text-teal-300" : "" %>">View Projects</a>
    
    <a href="<%= contextPath %>/GetDownloadRequestsServlet" 
       class="hover:text-teal-300 <%= currentPage.endsWith("/project_requests.jsp") ? "text-teal-300" : "" %>">Project Requests</a>
    <a href="<%= contextPath %>/AdminLogoutServlet" 
       class="text-red-400 hover:text-red-300">Logout</a>
  </nav>
</header>