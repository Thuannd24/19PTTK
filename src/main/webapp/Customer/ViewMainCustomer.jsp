<%@page contentType="text/html" pageEncoding="UTF-8"%> <%@ page
import="com.pttk.Model.Member" %>
<!DOCTYPE html>
<html lang="vi">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Trang khách hàng</title>

    <!-- CSS & Icons -->
    <link
      href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
      rel="stylesheet"
    />
    <link
      rel="stylesheet"
      href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css"
    />
    <link
      href="<%=request.getContextPath()%>/assets/css/customer.css"
      rel="stylesheet"
    />
  </head>

  <body style="display: flex; flex-direction: column">
    <% Member user = (Member) session.getAttribute("member"); %>

    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm">
      <div class="container">
        <a
          class="navbar-brand fw-bold d-flex align-items-center gap-2"
          href="#"
        >
          <i class="bi bi-shop text-primary"></i>
          <span>Nhà hàng ABC</span>
        </a>
        <div class="d-flex align-items-center ms-auto">
          <span class="me-3 text-muted">
            <i class="bi bi-person-circle me-1"></i>
            <%= user != null ? (user.getName()!=null ? user.getName() :
            user.getUsername()) : "Khách" %>
          </span>
          <a
            class="btn btn-outline-danger btn-sm"
            href="<%=request.getContextPath()%>/logout"
          >
            <i class="bi bi-box-arrow-right me-1"></i> Đăng xuất
          </a>
        </div>
      </div>
    </nav>

    <!-- Hero Section -->
    <div class="hero-section">
      <div class="welcome-card text-center">
        <div class="mb-4">
          <i
            class="bi bi-emoji-smile"
            style="font-size: 4rem; color: #0d6efd"
          ></i>
        </div>
        <h1 class="welcome-title mt-2">Chào mừng bạn!</h1>
        <p class="welcome-text">
          Xin chào
          <strong
            ><%= user != null ? (user.getName()!=null ? user.getName() :
            user.getUsername()) : "Khách" %></strong
          >,<br />
          Hãy bắt đầu trải nghiệm ẩm thực tuyệt vời của chúng tôi.
        </p>

        <!-- GIỮ NGUYÊN luồng đặt món -->
        <a
          class="btn btn-primary btn-pretty btn-lg rounded-pill px-4 px-sm-5 d-inline-flex align-items-center gap-2 shadow"
          href="<%=request.getContextPath()%>/Customer/ViewSelectTable.jsp"
        >
          <i class="bi bi-cart-plus"></i>
          <span>Đặt món ngay</span>
        </a>
      </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
  </body>
</html>
