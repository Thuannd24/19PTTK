<%@page contentType="text/html" pageEncoding="UTF-8"%> <%@ page
import="com.pttk.Model.Member" %> <% Member user = (Member)
session.getAttribute("member"); %>
<!DOCTYPE html>
<html lang="vi">
  <head>
    <meta charset="UTF-8" />
    <title>Sửa thông tin món ăn</title>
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
    <!-- NAVBAR -->
    <nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm">
      <div class="container">
        <a
          class="navbar-brand fw-bold d-flex align-items-center gap-2"
          href="<%=request.getContextPath()%>/Employee/ViewMainEmployee.jsp"
        >
          <i class="bi bi-arrow-left-circle text-primary"></i>
          Quay lại
        </a>
        <div class="position-absolute top-50 start-50 translate-middle">
          <span class="fw-bold" style="font-size: 1.25rem">
            Quản lý món ăn
          </span>
        </div>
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
            <i class="bi bi-box-arrow-right"></i> Đăng xuất
          </a>
        </div>
      </div>
    </nav>

    <!-- HERO SECTION -->
    <div class="hero-section">
      <div class="welcome-card">
        <h1 class="welcome-title text-center mt-4">Sửa thông tin món ăn</h1>
        <p class="welcome-text text-center">
          Chọn để xem danh sách món ăn và chỉnh sửa thông tin.
        </p>

        <!-- Nút chính -->
        <div class="text-center">
          <a
            class="btn btn-primary btn-pretty btn-lg rounded-pill px-4 px-sm-5 d-inline-flex align-items-center gap-2 shadow"
            href="<%=request.getContextPath()%>/Employee/ViewEditDish.jsp"
          >
            <i class="bi bi-pencil-square me-2"></i>
            Sửa thông tin món ăn
          </a>
        </div>
      </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
  </body>
</html>
