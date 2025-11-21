<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>To-Do List</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
    <style>
        :root { 
          --bg:#0f172a; 
          --panel:#111827; 
          --accent:#22d3ee; 
        }
        body{background:#f8f9fa;font-family:Inter,system-ui,Arial}

        /* Custom Navbar (same as chatbot & home) */
        .navbar {
          background:#0b1220;
          display:flex;
          justify-content:space-between;
          align-items:center;
          padding:12px 24px;
          border-bottom:1px solid #1f2937;
          position:sticky;
          top:0;
          z-index:1000;
        }
        .navbar .logo {
          font-size:18px;
          font-weight:700;
          color:var(--accent);
        }
        .navbar ul {
          list-style:none;
          display:flex;
          gap:20px;
          margin:0;
        }
        .navbar ul li a {
          color:#e5e7eb;
          text-decoration:none;
          font-weight:500;
          transition:color .3s;
        }
        .navbar ul li a:hover {
          color:var(--accent);
        }

        /* Task Cards */
        .task-card {
            min-height: 180px;
            transition: transform 0.2s ease-in-out;
        }
        .task-card:hover {
            box-shadow: 0 6px 12px rgba(0,0,0,0.15);
            transform: translateY(-4px);
        }
        .sticky-pending { background-color: #fff3cd; }
        .sticky-completed { background-color: #d4edda; }
        .sticky-default { background-color: #e2e3e5; }
    </style>
</head>
<body style="display:flex;flex-direction:column;min-height:100vh;">

<%@ include file="navbar.jsp" %>

<main class="flex-fill">
    <div class="container mt-5">
        <!-- Page Header -->
        <div class="text-center mb-4">
            <h1 class="fw-bold text-primary">My To-Do List</h1>
            <p class="text-muted">Manage your tasks efficiently</p>
        </div>

        <!-- Add Task Form -->
        <div class="card shadow-sm mb-4 rounded-3">
            <div class="card-header bg-primary text-white">
                <h5 class="mb-0">Add New Task</h5>
            </div>
            <div class="card-body">
                <form action="add" method="post" class="row g-3">
                    <div class="col-md-3">
                        <input type="text" name="title" class="form-control" placeholder="Title" required>
                    </div>
                    <div class="col-md-4">
                        <input type="text" name="description" class="form-control" placeholder="Description">
                    </div>
                    <div class="col-md-3">
                        <input type="date" name="due_date" class="form-control">
                    </div>
                    <div class="col-md-2 d-grid">
                        <button type="submit" class="btn btn-success">Add Task</button>
                    </div>
                </form>
            </div>
        </div>

        <!-- Sticky Wall -->
        <div class="row g-4">
            <c:forEach var="task" items="${tasks}">
                <div class="col-md-4">
                    <div class="card task-card shadow-sm rounded-3 
                        ${task.status eq 'completed' ? 'sticky-completed' : 
                          (task.status eq 'pending' ? 'sticky-pending' : 'sticky-default')}">

                        <div class="card-body d-flex flex-column">
                            <h5 class="card-title fw-bold">${task.title}</h5>
                            <p class="card-text text-muted">${task.description}</p>
                            <p class="mb-1"><strong>Due:</strong> ${fn:substring(task.due_date,0,10)}</p>
                            <p><span class="badge 
                                ${task.status eq 'completed' ? 'bg-success' : 'bg-warning text-dark'}">
                                ${task.status}
                            </span></p>

                            <div class="mt-auto d-flex gap-2">
                                <!-- Edit Button -->
                                <button type="button" 
                                        class="btn btn-sm btn-outline-primary w-100 edit-btn"
                                        data-id="${task.id}"
                                        data-title="${task.title}"
                                        data-description="${task.description}"
                                        data-date="${fn:substring(task.due_date,0,10)}"
                                        data-status="${task.status}">
                                    Edit
                                </button>

                                <!-- Delete Form -->
                                <form action="delete" method="post" 
                                      onsubmit="return confirm('Are you sure you want to delete this task?');" 
                                      class="flex-fill">
                                    <input type="hidden" name="id" value="${task.id}">
                                    <button type="submit" class="btn btn-sm btn-outline-danger w-100">Delete</button>
                                </form>
                            </div>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>

    <!-- Edit Task Modal -->
    <div class="modal fade" id="editModal" tabindex="-1" aria-hidden="true">
      <div class="modal-dialog">
        <div class="modal-content">
          <form action="edit" method="post">
            <div class="modal-header">
              <h5 class="modal-title">Edit Task</h5>
              <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
              <input type="hidden" name="id" id="edit-id">
              <div class="mb-3">
                <label class="form-label">Title</label>
                <input type="text" name="title" id="edit-title" class="form-control" required>
              </div>
              <div class="mb-3">
                <label class="form-label">Description</label>
                <input type="text" name="description" id="edit-description" class="form-control">
              </div>
              <div class="mb-3">
                <label class="form-label">Due Date</label>
                <input type="date" name="due_date" id="edit-date" class="form-control">
              </div>
              <div class="mb-3">
                <label class="form-label">Status</label>
                <select name="status" id="edit-status" class="form-select">
                  <option value="pending">Pending</option>
                  <option value="completed">Completed</option>
                </select>
              </div>
            </div>
            <div class="modal-footer">
              <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
              <button type="submit" class="btn btn-primary">Save Changes</button>
            </div>
          </form>
        </div>
      </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <script>
      document.querySelectorAll('.edit-btn').forEach(btn => {
        btn.addEventListener('click', () => {
          document.getElementById('edit-id').value = btn.dataset.id;
          document.getElementById('edit-title').value = btn.dataset.title;
          document.getElementById('edit-description').value = btn.dataset.description;
          document.getElementById('edit-date').value = btn.dataset.date;
          document.getElementById('edit-status').value = btn.dataset.status;

          let modal = new bootstrap.Modal(document.getElementById('editModal'));
          modal.show();
        });
      });
    </script>
</main>
<%@ include file="footer.jsp" %>
</body>
</html>
