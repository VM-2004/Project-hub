<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Project - Admin</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <script>
    document.addEventListener('DOMContentLoaded', function() {
        // Client-side validation
        const form = document.querySelector('form');
        if (form) {
            form.addEventListener('submit', function(e) {
                const name = document.querySelector('[name="projectName"]').value.trim();
                const category = document.querySelector('[name="category"]').value;
                
                if (!name) {
                    e.preventDefault();
                    alert('Project name is required');
                    return;
                }
                
                if (!category) {
                    e.preventDefault();
                    alert('Category is required');
                    return;
                }
            });
        }
        
        // File removal handler
        const removeFileLink = document.querySelector('.remove-file');
        if (removeFileLink) {
            removeFileLink.addEventListener('click', function(e) {
                e.preventDefault();
                if (confirm('Are you sure you want to remove this file?')) {
                    // Add hidden input to indicate file removal
                    const input = document.createElement('input');
                    input.type = 'hidden';
                    input.name = 'removeFile';
                    input.value = 'true';
                    form.appendChild(input);
                    // Hide file display
                    this.closest('.file-display').remove();
                }
            });
        }
    });
    </script>
</head>
<body class="bg-gray-900 text-gray-100 min-h-screen flex flex-col">

<main class="flex-grow flex items-center justify-center p-6">
    <div class="bg-gray-800 rounded-xl shadow-xl w-full max-w-2xl p-8">
        <h2 class="text-3xl font-bold text-teal-400 mb-6 text-center">Edit Project</h2>

        <c:if test="${not empty errorMessage}">
            <div class="mb-4 px-4 py-2 bg-red-700 text-red-100 font-semibold rounded text-center">
                <c:out value="${errorMessage}"/>
            </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/EditProjectServlet" method="post" enctype="multipart/form-data" class="space-y-5">
            <input type="hidden" name="projectId" value="${project.id}" />

            <div>
                <label class="block mb-1 font-semibold">Project Name</label>
                <input type="text" name="projectName"
                       value="${project.title}" 
                       class="w-full px-4 py-2 bg-gray-700 rounded border border-gray-600 focus:border-teal-400 focus:outline-none"/>
            </div>

            <div>
                <label class="block mb-1 font-semibold">Category</label>
                <select name="category"
                        class="w-full px-4 py-2 bg-gray-700 rounded border border-gray-600 focus:border-teal-400 focus:outline-none">
                    <option value="">-- Select Category --</option>
                    <option value="Web development" ${project.category == 'Web development' ? 'selected' : ''}>Web development</option>
                    <option value="Java Project" ${project.category == 'Java Project' ? 'selected' : ''}>Java Project</option>
                    <option value="AI & ML" ${project.category == 'AI & ML' ? 'selected' : ''}>AI & ML</option>
                    <option value="Mobile App" ${project.category == 'Mobile App' ? 'selected' : ''}>Mobile App</option>
                </select>
            </div>

            <div>
                <label class="block mb-1 font-semibold">Description</label>
                <textarea name="description" rows="4"
                          class="w-full px-4 py-2 bg-gray-700 rounded border border-gray-600 focus:border-teal-400 focus:outline-none">${project.description}</textarea>
            </div>

            <div>
                <label class="block mb-1 font-semibold">Project File</label>
                <input type="file" name="projectFile" accept=".zip,.rar,.7z"
                       class="w-full px-4 py-2 bg-gray-700 rounded border border-gray-600 focus:border-teal-400 focus:outline-none"/>
                
                <c:if test="${not empty project.fileName}">
                    <div class="file-display mt-2 p-3 bg-gray-700 rounded border border-gray-600">
                        <p class="text-sm text-gray-300">Current file: ${project.fileName}</p>
                        <a href="#" class="remove-file text-red-400 text-sm hover:text-red-300 mt-1 inline-block">
                            Remove file
                        </a>
                    </div>
                </c:if>
            </div>

            <div class="flex justify-center space-x-4 pt-4">
                <button type="submit"
                        class="bg-teal-500 hover:bg-teal-600 px-6 py-2 rounded-full font-semibold transition-colors">
                    Update Project
                </button>
                <a href="${pageContext.request.contextPath}/ViewProjectsServlet"
                   class="bg-gray-600 hover:bg-gray-500 px-6 py-2 rounded-full font-semibold transition-colors">
                    Cancel
                </a>
            </div>
        </form>
    </div>
</main>
</body>
</html>