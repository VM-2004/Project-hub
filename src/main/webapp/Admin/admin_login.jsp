<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="javax.servlet.http.HttpSession" %>
<%
    String errorMsg = (String) request.getAttribute("errorMsg");
    String successMsg = (String) session.getAttribute("successMsg");
    if (successMsg != null) {
        session.removeAttribute("successMsg"); // Remove the message after displaying
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Admin Login - ProjectHub</title>
<script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gradient-to-b from-gray-900 via-gray-800 to-gray-900 text-gray-100 flex items-center justify-center min-h-screen">

<div class="bg-gray-800 rounded-2xl shadow-2xl p-8 w-full max-w-md">
  <h1 class="text-3xl font-bold text-teal-400 text-center mb-6">Admin Login</h1>

  <% if (errorMsg != null) { %>
    <div class="text-red-500 font-semibold text-center p-2 rounded mb-4">
      <%= errorMsg %>
    </div>
  <% } %>
  
  <% if (successMsg != null) { %>
    <div class="text-green-500 font-semibold text-center p-2 rounded mb-4">
      <%= successMsg %>
    </div>
  <% } %>

  <form action="<%=request.getContextPath()%>/AdminLogin" method="post" class="space-y-5">
    <div>
      <label class="block mb-1 text-gray-300" for="email">Email</label>
      <input type="email" id="email" name="email"
        class="w-full px-4 py-2 rounded-lg bg-gray-700 text-gray-100 border border-gray-600 focus:outline-none focus:border-teal-400"
        placeholder="admin@example.com" required>
    </div>

    <div>
      <label class="block mb-1 text-gray-300" for="password">Password</label>
      <input type="password" id="password" name="password"
        class="w-full px-4 py-2 rounded-lg bg-gray-700 text-gray-100 border border-gray-600 focus:outline-none focus:border-teal-400"
        placeholder="********" required>
    </div>

    <button type="submit"
      class="w-full bg-teal-500 hover:bg-teal-600 text-white font-semibold py-2 rounded-full shadow-md transition transform hover:-translate-y-0.5">
      Login
    </button>
  </form>

  <div class="text-center mt-4">
    <a href="../index.jsp" class="text-sm text-gray-400 hover:text-teal-300">← Back to home</a>
  </div>
</div>

</body>
</html>