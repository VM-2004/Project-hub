<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>ProjectHub - Login</title>
  <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gradient-to-b from-gray-900 via-gray-800 to-gray-900 text-gray-100 min-h-screen flex items-center justify-center">

  <div class="bg-gray-800 rounded-2xl shadow-2xl p-8 w-full max-w-md mx-4">

    <h2 class="text-3xl font-bold text-center text-teal-400 mb-6">Welcome Back</h2>

    <%-- Show login error if any --%>
    <c:if test="${not empty errorMsg}">
      <p class="text-red-400 text-center mb-4">${errorMsg}</p>
    </c:if>

    <%-- Check logoutMsg from session, move to request so JSTL can see it --%>
    <%
        String logoutMsg = (String) session.getAttribute("logoutMsg");
        if (logoutMsg != null) {
            session.removeAttribute("logoutMsg");  // remove so it shows only once
            request.setAttribute("logoutMsg", logoutMsg); // set to request scope
        }
    %>

    <%-- Show logout message --%>
    <c:if test="${not empty logoutMsg}">
        <p class="text-green-400 text-center mb-4">${logoutMsg}</p>
    </c:if>

    <form action="${pageContext.request.contextPath}/LoginServlet" method="post" class="space-y-4">
      <div>
        <label class="block mb-1 text-sm text-gray-300">Email Address</label>
        <input type="email" name="email" placeholder="you@example.com"
          class="w-full px-4 py-2 bg-gray-700 rounded-lg focus:outline-none focus:ring-2 focus:ring-teal-500 transition" required>
      </div>

      <div>
        <label class="block mb-1 text-sm text-gray-300">Password</label>
        <input type="password" name="password" placeholder="********"
          class="w-full px-4 py-2 bg-gray-700 rounded-lg focus:outline-none focus:ring-2 focus:ring-teal-500 transition" required>
      </div>

      <button type="submit"
        class="w-full bg-teal-500 hover:bg-teal-600 text-white font-medium py-2 rounded-lg shadow-md transition transform hover:-translate-y-0.5">Login</button>
    </form>

    <p class="text-sm text-center text-gray-400 mt-4">Don’t have an account?
      <a href="register.jsp" class="text-teal-400 hover:underline">Register here</a>
    </p>

  </div>

</body>
</html>
