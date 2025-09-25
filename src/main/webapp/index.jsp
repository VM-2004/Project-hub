<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>ProjectHub - Home</title>
  <script src="https://cdn.tailwindcss.com"></script>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"/>
  <script src="https://cdn.jsdelivr.net/npm/@emailjs/browser@3/dist/email.min.js"></script>
</head>
<body class="bg-gray-900 text-gray-100">

  <!-- Hero Section with Slider -->
  <section class="relative min-h-screen flex items-center justify-center overflow-hidden">
    <div class="absolute inset-0">
      <div id="slider" class="w-full h-full absolute inset-0 transition-opacity duration-1000">
        <img src="https://images.unsplash.com/photo-1649451844802-f444b7885ec1?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D" class="w-full h-full object-cover absolute inset-0 opacity-100 slider-image" />
        <img src="https://images.unsplash.com/photo-1484807352052-23338990c6c6?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D" class="w-full h-full object-cover absolute inset-0 opacity-0 slider-image" />
        <img src="https://images.unsplash.com/photo-1618388810903-840bb0d15ea5?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D" class="w-full h-full object-cover absolute inset-0 opacity-0 slider-image" />
      </div>
      <div class="absolute inset-0 bg-black bg-opacity-60"></div>
    </div>
    <div class="relative z-10 text-center animate__animated animate__fadeInDown">
      <h1 class="text-5xl md:text-6xl font-bold text-teal-400 mb-4">Welcome to ProjectHub</h1>
      <p class="max-w-xl mx-auto text-lg text-gray-300 mb-8">Discover, share, and manage academic and personal projects in one place.</p>
      <div class="flex justify-center space-x-4">
        <a href="User/login.jsp" class="bg-teal-500 hover:bg-teal-600 text-white font-semibold px-6 py-3 rounded-full shadow transition transform hover:-translate-y-1">User Login</a>
        <a href="Admin/admin_login.jsp" class="bg-pink-500 hover:bg-pink-600 text-white font-semibold px-6 py-3 rounded-full shadow transition transform hover:-translate-y-1">Admin Login</a>
      </div>
    </div>
  </section>

  <!-- Featured Projects -->
  <section class="py-16 bg-gradient-to-b from-gray-900 to-gray-800">
    <div class="container mx-auto px-6">
      <h2 class="text-3xl font-bold text-center text-teal-400 mb-10 animate__animated animate__fadeIn">Featured Projects</h2>
      <div class="grid grid-cols-1 md:grid-cols-3 gap-8">
        <div class="bg-gray-800 rounded-xl shadow hover:shadow-xl p-6 animate__animated animate__fadeInUp">
          <img src="https://source.unsplash.com/400x250/?website" alt="Project" class="rounded-lg mb-4">
          <h3 class="font-semibold text-lg text-teal-300 mb-2">E-commerce Website</h3>
          <p class="text-gray-400 text-sm">A modern online store with full CRUD and payment integration.</p>
        </div>
        <div class="bg-gray-800 rounded-xl shadow hover:shadow-xl p-6 animate__animated animate__fadeInUp delay-200">
          <img src="https://source.unsplash.com/400x250/?chat,app" alt="Project" class="rounded-lg mb-4">
          <h3 class="font-semibold text-lg text-teal-300 mb-2">Real-time Chat App</h3>
          <p class="text-gray-400 text-sm">Instant messaging platform using WebSocket and Node.js backend.</p>
        </div>
        <div class="bg-gray-800 rounded-xl shadow hover:shadow-xl p-6 animate__animated animate__fadeInUp delay-400">
          <img src="https://source.unsplash.com/400x250/?student,portal" alt="Project" class="rounded-lg mb-4">
          <h3 class="font-semibold text-lg text-teal-300 mb-2">Student Portal</h3>
          <p class="text-gray-400 text-sm">Manage student data, assignments, and grades securely online.</p>
        </div>
      </div>
    </div>
  </section>

  <!-- About Section -->
  <section class="py-16 bg-gray-900">
    <div class="container mx-auto px-6 text-center max-w-3xl animate__animated animate__fadeIn">
      <h2 class="text-3xl font-bold text-teal-400 mb-4">Why ProjectHub?</h2>
      <p class="text-gray-400 mb-6">ProjectHub is your one-stop solution to upload, manage, and explore a variety of academic and professional projects. Whether you're a student, developer, or educator, easily showcase your work or get inspired by others.</p>
      <a href="User/register.jsp" class="bg-teal-500 hover:bg-teal-600 text-white font-semibold px-6 py-3 rounded-full shadow transition transform hover:-translate-y-1">Get Started</a>
    </div>
  </section>

  <!-- More About Section -->
  <section class="py-16 bg-gradient-to-b from-gray-800 to-gray-900">
    <div class="container mx-auto px-6 text-center max-w-4xl animate__animated animate__fadeInUp">
      <h2 class="text-3xl font-bold text-teal-400 mb-4">More About ProjectHub</h2>
      <p class="text-gray-400 mb-6">Our platform is designed for students, educators, and professionals to collaborate and share projects. From web apps to AI, explore countless ideas and build your network in a supportive community.</p>
      <p class="text-gray-400">Stay connected, learn from peers, and bring your creative vision to life!</p>
    </div>
  </section>

  <!-- Contact Form Section -->
  <section class="py-16 bg-gray-900">
    <div class="container mx-auto px-6 max-w-2xl animate__animated animate__fadeIn">
      <h2 class="text-3xl font-bold text-center text-teal-400 mb-6">Contact Us</h2>
      <form id="contact-form" class="space-y-6 bg-gray-800 p-8 rounded-xl shadow">
  <div>
    <label class="block mb-2 text-teal-300">Your Name</label>
    <input type="text" name="name" required class="w-full px-4 py-2 bg-gray-700 rounded border border-gray-600 focus:outline-none focus:border-teal-400">
  </div>
  <div>
    <label class="block mb-2 text-teal-300">Your Email</label>
    <input type="email" name="email" required class="w-full px-4 py-2 bg-gray-700 rounded border border-gray-600 focus:outline-none focus:border-teal-400">
  </div>
  <div>
    <label class="block mb-2 text-teal-300">Subject</label>
    <input type="text" name="subject" required class="w-full px-4 py-2 bg-gray-700 rounded border border-gray-600 focus:outline-none focus:border-teal-400">
  </div>
  <div>
    <label class="block mb-2 text-teal-300">Message</label>
    <textarea name="message" rows="4" required class="w-full px-4 py-2 bg-gray-700 rounded border border-gray-600 focus:outline-none focus:border-teal-400"></textarea>
  </div>
  <div class="text-center">
    <button type="submit" class="bg-teal-500 hover:bg-teal-600 text-white font-semibold px-6 py-3 rounded-full shadow transition transform hover:-translate-y-0.5">Send Message</button>
  </div>
</form>

    </div>
  </section>

  <!-- Footer -->
  <footer class="bg-gray-800 text-gray-500 text-center py-4">
    © 2025 ProjectHub. All rights reserved.
  </footer>


<script>
  // Initialize EmailJS
  (function(){
    emailjs.init("BEIxCv1wxHZ0xzFZG");
  })();

  // Handle form submission
  document.getElementById("contact-form").addEventListener("submit", function(e) {
    e.preventDefault();

    emailjs.sendForm('service_pgb88eh', 'template_o5lpc2o', this)
      .then(function(response) {
         console.log('SUCCESS!', response.status, response.text);
         alert("Message sent successfully!");
      }, function(error) {
         console.log('FAILED...', error);
         alert("Failed to send message. Please try again!");
      });
  });
</script>


  <!-- Slider Script -->
  <script>
    const images = document.querySelectorAll('.slider-image');
    let current = 0;
    setInterval(() => {
      images[current].classList.remove('opacity-100');
      images[current].classList.add('opacity-0');
      current = (current + 1) % images.length;
      images[current].classList.remove('opacity-0');
      images[current].classList.add('opacity-100');
    }, 5000);
  </script>
</body>
</html>
