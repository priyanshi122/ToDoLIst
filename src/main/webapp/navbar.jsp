<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Detect current page name dynamically
    String currentPage = request.getRequestURI();
%>

<nav class="navbar">
  <div class="logo">ToDoList</div>
  <ul>
    <li>
      <a href="home.jsp" class="<%= currentPage.contains("home.jsp") ? "active" : "" %>">Home</a>
    </li>
    <li>
      <a href="list" class="<%= currentPage.contains("dashboard.jsp") || currentPage.contains("list") ? "active" : "" %>">Dashboard</a>
    </li>
    <li>
      <a href="chatbot.jsp" class="<%= currentPage.contains("chatbot.jsp") ? "active" : "" %>">Chatbot</a>
    </li>
    <li>
      <form action="LogoutServlet" method="post" style="display:inline;">
        <button type="submit" class="btn btn-sm btn-outline-light">Logout</button>
      </form>
    </li>
  </ul>
</nav>

<style>
  .navbar {
    background: #0b1220;
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 12px 24px;
    border-bottom: 1px solid #1f2937;
    position: sticky;
    top: 0;
    z-index: 1000;
  }
  .navbar .logo {
    font-size: 18px;
    font-weight: 700;
    color: #22d3ee;
  }
  .navbar ul {
    list-style: none;
    display: flex;
    gap: 20px;
    margin: 0;
  }
  .navbar ul li a {
    color: #e5e7eb;
    text-decoration: none;
    font-weight: 500;
    transition: color .3s;
    padding-bottom: 2px;
    border-bottom: 2px solid transparent;
  }
  .navbar ul li a:hover {
    color: #22d3ee;
  }
  /* Active page highlight */
  .navbar ul li a.active {
    color: #22d3ee;
    border-bottom: 2px solid #22d3ee;
  }
</style>
