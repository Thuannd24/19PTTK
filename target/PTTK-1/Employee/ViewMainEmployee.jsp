<%@page contentType="text/html" pageEncoding="UTF-8"%> <%@ page
import="com.pttk.Model.Member" %>
<!DOCTYPE html>
<html lang="vi">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Trang nhân viên</title>

    <!-- CSS & Icons giữ nguyên -->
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
            user.getUsername()) : "Nhân viên" %>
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
        <h1 class="welcome-title mt-4">Chào mừng!</h1>
        <p class="welcome-text">
          Xin chào
          <strong
            ><%= user != null ? (user.getName()!=null ? user.getName() :
            user.getUsername()) : "Nhân viên" %></strong
          >!<br />
          Hãy bắt đầu quản lý dữ liệu nhà hàng ngay bây giờ.
        </p>

        <a
          class="btn btn-primary btn-pretty btn-lg rounded-pill px-4 px-sm-5 d-inline-flex align-items-center gap-2 shadow"
          href="<%=request.getContextPath()%>/Employee/ViewManageDish.jsp"
        >
          <i class="bi bi-box-seam"></i>
          <span>Quản lý món ăn</span>
        </a>
      </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
  </body>
</html>
