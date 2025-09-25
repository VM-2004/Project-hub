<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%
    // Only declare once: these will be used below
    String currentPage = request.getRequestURI();
    String contextPath = request.getContextPath();
%>
<!-- Navbar -->
<header class="bg-gray-800 shadow p-4 flex justify-between items-center">
  <h1 class="text-2xl font-bold text-teal-400">ProjectHub</h1>
  <nav class="space-x-6 font-semibold">
    <a href="<%= contextPath %>/User/home.jsp"
       class="hover:text-teal-300 <%= currentPage.endsWith("/home.jsp") ? "text-teal-300" : "" %>">Home</a>

    <a href="<%= contextPath %>/User/profile.jsp"
       class="hover:text-teal-300 <%= currentPage.endsWith("/profile.jsp") ? "text-teal-300" : "" %>">My Profile</a>

    <a href="<%= contextPath %>/ViewProjectServlet"
       class="hover:text-teal-300 <%= currentPage.endsWith("/view_project.jsp") ? "text-teal-300" : "" %>">View Projects</a>

    <a href="<%= contextPath %>/LogoutServlet"
       class="text-red-400 hover:text-red-300">Logout</a>
  </nav>
</header>
