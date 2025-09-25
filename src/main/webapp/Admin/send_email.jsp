<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Send Email - Admin Panel</title>
  <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gradient-to-b from-gray-900 via-gray-800 to-gray-900 text-gray-100 min-h-screen flex flex-col">

  <%@ include file="admin_navbar.jsp" %>
  
  <!-- Main Content -->
  <main class="flex-grow container mx-auto px-4 py-8">
    <div class="flex items-center justify-center mb-6">
      <svg class="w-8 h-8 text-teal-400 mr-2" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
        <path stroke-linecap="round" stroke-linejoin="round" d="M16 12H8m8-4H8m8 8H8" />
      </svg>
      <h2 class="text-3xl font-bold text-teal-400">Send Email to User</h2>
    </div>

    <form action="SendEmailServlet" method="post" enctype="multipart/form-data"
          class="max-w-2xl mx-auto bg-gray-800 rounded-2xl shadow-xl p-8 space-y-6">

      <!-- Recipient Email -->
      <div>
        <label for="email" class="block mb-2 text-sm font-medium text-teal-300">Recipient Email</label>
        <input type="email" id="email" name="email" required placeholder="user@example.com"
               class="w-full px-4 py-2 bg-gray-700 rounded-lg border border-gray-600 focus:outline-none focus:border-teal-400">
      </div>

      <!-- Subject -->
      <div>
        <label for="subject" class="block mb-2 text-sm font-medium text-teal-300">Subject</label>
        <input type="text" id="subject" name="subject" required placeholder="Email subject"
               class="w-full px-4 py-2 bg-gray-700 rounded-lg border border-gray-600 focus:outline-none focus:border-teal-400">
      </div>

      <!-- Message -->
      <div>
        <label for="message" class="block mb-2 text-sm font-medium text-teal-300">Message</label>
        <textarea id="message" name="message" rows="4" required placeholder="Type your message here..."
                  class="w-full px-4 py-2 bg-gray-700 rounded-lg border border-gray-600 focus:outline-none focus:border-teal-400"></textarea>
      </div>

      <!-- Optional ZIP attachment -->
      <div>
        <label for="file" class="block mb-2 text-sm font-medium text-teal-300">Attach ZIP file (optional)</label>
        <input type="file" id="file" name="file" accept=".zip"
               class="w-full text-gray-300 file:mr-4 file:py-2 file:px-4
                      file:rounded-full file:border-0
                      file:text-sm file:font-semibold
                      file:bg-teal-500 file:text-white
                      hover:file:bg-teal-600 cursor-pointer">
      </div>

      <!-- Submit Button -->
      <div class="text-center">
        <button type="submit"
                class="flex items-center justify-center bg-teal-500 hover:bg-teal-600 text-white font-semibold px-6 py-2 rounded-full shadow-md transition transform hover:-translate-y-0.5">
          <svg class="w-5 h-5 mr-2" fill="none" stroke="currentColor" stroke-width="2"
               viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" d="M16 12H8m8-4H8m8 8H8" />
          </svg>
          Send Email
        </button>
      </div>
    </form>
  </main>

  <!-- Footer -->
  <footer class="bg-gray-800 text-gray-500 text-center py-3 mt-4">
    © 2025 ProjectHub Admin Panel. All rights reserved.
  </footer>

</body>
</html>
