<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="com.pttk.Model.Member, com.pttk.Model.Dish, java.text.DecimalFormat" %>
<%
    Member m = (Member) session.getAttribute("member");
    Dish dish = (Dish) request.getAttribute("dish");
    DecimalFormat vnd = new DecimalFormat("#,##0");
%>
<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Chi tiết món ăn</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" />
  <link href="<%=request.getContextPath()%>/assets/css/customer.css" rel="stylesheet" />
</head>
<body>
  <!-- Navbar -->
  <nav class="navbar navbar-light bg-white shadow-sm">
    <div class="container position-relative">
      <a
        class="navbar-brand fw-bold d-flex align-items-center gap-2"
        href="<%=request.getContextPath()%>/dish?action=list"
      >
        <i class="bi bi-arrow-left-circle text-primary"></i> Quay lại
      </a>

      <!-- Tiêu đề giữa -->
      <div class="position-absolute top-50 start-50 translate-middle">
        <span class="fw-bold" style="font-size: 1.25rem">
          Quản lý món ăn
        </span>
      </div>

      <div class="d-flex align-items-center ms-auto">
        <span class="me-3 text-muted">
          <i class="bi bi-person-circle me-1"></i>
          <%= m != null ? (m.getName() != null ? m.getName() : m.getUsername()) : "Nhân viên" %>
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

  <!-- Main Content -->
  <div class="container my-4">
    <%
      String successMsg = (String) session.getAttribute("dishUpdateSuccess");
      if (successMsg != null) {
    %>
      <div class="alert alert-success alert-dismissible fade show mb-3" role="alert">
        <i class="bi bi-check-circle me-2"></i>
        <%= successMsg %>
        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
      </div>
    <%
          session.removeAttribute("dishUpdateSuccess");
      }
    %>

    <% if (dish == null) { %>
      <!-- Không tìm thấy món -->
      <div class="alert alert-warning" role="alert">
        <i class="bi bi-exclamation-triangle me-2"></i>
        Không tìm thấy món ăn.
      </div>
    <% } else { 
         String cat = dish.getCategory() != null ? dish.getCategory() : "";
    %>
      <!-- Card chi tiết món -->
      <div class="card shadow-sm">
        <div class="card-header bg-primary text-white">
          <h5 class="mb-0">
            <i class="bi bi-info-circle me-2"></i>
            Chi tiết món ăn
          </h5>
        </div>
        <div class="card-body">
          <form action="<%=request.getContextPath()%>/dish" method="post">
            <input type="hidden" name="action" value="update" />
            <input type="hidden" name="id" value="<%= dish.getId() %>" />

            <div class="row g-3">
              <!-- Mã món -->
              <div class="col-md-6">
                <label class="form-label fw-bold">
                  <i class="bi bi-hash text-primary me-1"></i>
                  Mã món
                </label>
                <input type="text" class="form-control" value="<%= dish.getId() %>" disabled />
              </div>

              <!-- Trạng thái -->
              <div class="col-md-6">
                <label class="form-label fw-bold">Trạng thái</label>
                <select name="status" class="form-select" required>
                  <option value="available"   <%= "available".equals(dish.getStatus())   ? "selected" : "" %>>Có sẵn</option>
                  <option value="unavailable" <%= "unavailable".equals(dish.getStatus()) ? "selected" : "" %>>Hết món</option>
                </select>
              </div>

              <!-- Tên món -->
              <div class="col-md-6">
                <label class="form-label fw-bold">
                  <i class="bi bi-card-text text-primary me-1"></i>
                  Tên món ăn
                </label>
                <input
                  type="text"
                  name="name"
                  class="form-control"
                  value="<%= dish.getName() %>"
                  required
                  placeholder="Nhập tên món..."
                />
              </div>

              <!-- Thể loại -->
              <div class="col-md-6">
                <label class="form-label fw-bold">
                  <i class="bi bi-tags text-primary me-1"></i>
                  Thể loại
                </label>
                <select name="category" class="form-select" required>
                  <option value="Khai vị"              <%= "Khai vị".equals(cat)              ? "selected" : "" %>>Khai vị</option>
                  <option value="Món nước"             <%= "Món nước".equals(cat)             ? "selected" : "" %>>Món nước</option>
                  <option value="Món cơm - bún - mì"   <%= "Món cơm - bún - mì".equals(cat)   ? "selected" : "" %>>Món cơm - bún - mì</option>
                  <option value="Món chính"            <%= "Món chính".equals(cat)            ? "selected" : "" %>>Món chính</option>
                  <option value="Lẩu"                  <%= "Lẩu".equals(cat)                  ? "selected" : "" %>>Lẩu</option>
                  <option value="Ăn nhanh"             <%= "Ăn nhanh".equals(cat)             ? "selected" : "" %>>Ăn nhanh</option>
                  <option value="Khác"                 <%= "Khác".equals(cat)                 ? "selected" : "" %>>Khác</option>
                </select>
              </div>

              <!-- Giá -->
              <div class="col-md-6">
                <label class="form-label fw-bold">
                  <i class="bi bi-cash text-primary me-1"></i>
                  Giá bán (₫) <span class="text-danger">*</span>
                </label>
                <input
                  type="number"
                  name="price"
                  class="form-control"
                  value="<%= (int)dish.getPrice() %>"
                  min="1000"
                  step="1000"
                  required
                  placeholder="Nhập giá bán..."
                />
              </div>

              <!-- Mô tả -->
              <div class="col-12">
                <label class="form-label fw-bold">
                  <i class="bi bi-file-text text-primary me-1"></i>
                  Mô tả món ăn
                </label>
                <textarea
                  name="description"
                  class="form-control"
                  rows="4"
                  placeholder="Nhập mô tả chi tiết..."
                ><%= dish.getDescription() == null ? "" : dish.getDescription() %></textarea>
              </div>
            </div>

            <!-- Action buttons -->
            <div class="d-flex gap-2 mt-4">
              <button type="submit" class="btn btn-primary">
                <i class="bi bi-check-circle me-1"></i>
                Lưu thay đổi
              </button>
              <a href="<%=request.getContextPath()%>/dish?action=list" class="btn btn-secondary">
                <i class="bi bi-x-circle me-1"></i>
                Hủy
              </a>
            </div>
          </form>
        </div>
      </div>
    <% } %>
  </div>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
  <script>
  // Validation form
  document.querySelector('form').addEventListener('submit', function(e) {
    const priceInput = document.querySelector('input[name="price"]');
    const price = parseInt(priceInput.value);
    
    if (!priceInput.value || price <= 0) {
      e.preventDefault();
      alert('Vui lòng nhập giá bán hợp lệ (tối thiểu 1,000₫)!');
      priceInput.focus();
      return false;
    }
    
    if (price < 1000) {
      e.preventDefault();
      alert('Giá bán phải tối thiểu 1,000₫!');
      priceInput.focus();
      return false;
    }
  });
  </script>
</body>
</html>
