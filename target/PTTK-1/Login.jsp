<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Nhà Hàng Luxury - Đăng nhập</title>
    <!-- Bootstrap CSS (CDN) -->
    <link
      href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
      rel="stylesheet"
    />
    <!-- Custom CSS -->
    <link
      rel="stylesheet"
      href="${pageContext.request.contextPath}/assets/css/login.css"
    />
  </head>
  <body>
    <div class="login-wrapper">
      <div class="card card-login shadow-sm">
        <div class="card-body">
          <div class="text-center mb-3">
            <!-- <div class="logo-lg">🍽️</div> -->
            <h3 class="mt-2">Nhà Hàng ABC</h3>
            <p class="text-muted small">Đăng nhập để tiếp tục</p>
          </div>

          <form method="post" action="${pageContext.request.contextPath}/login">
            <div class="mb-3">
              <label for="username" class="form-label">Tài khoản</label>
              <div class="input-group">
                <span class="input-group-text"
                  ><i class="bi bi-person"></i
                ></span>
                <input
                  type="text"
                  class="form-control"
                  id="username"
                  name="username"
                  placeholder="Nhập tài khoản"
                  value="${param.username}"
                  required
                />
              </div>
            </div>

            <div class="mb-3">
              <label for="password" class="form-label">Mật khẩu</label>
              <div class="input-group">
                <span class="input-group-text"><i class="bi bi-lock"></i></span>
                <input
                  type="password"
                  class="form-control"
                  id="password"
                  name="password"
                  placeholder="Nhập mật khẩu"
                  required
                />
                <button
                  type="button"
                  class="btn btn-outline-secondary"
                  id="togglePassword"
                >
                  Hiện
                </button>
              </div>
            </div>

            <div class="d-grid mb-3">
              <button class="btn btn-warning btn-lg text-dark" type="submit">
                ↪ Đăng nhập
              </button>
            </div>

            <div class="text-center">
              <a href="#" class="text-decoration-none">Quên mật khẩu?</a>
            </div>
          </form>

          <%-- Error message --%> <% if (request.getAttribute("error") != null)
          { %>
          <div class="mt-3">
            <div class="alert alert-danger" role="alert">
              <%= request.getAttribute("error") %>
            </div>
          </div>
          <% } %>
        </div>
      </div>
    </div>

    <!-- Bootstrap Icons -->
    <link
      rel="stylesheet"
      href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css"
    />
    <!-- Bootstrap JS bundle (CDN) -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <!-- Custom JS -->
    <script src="${pageContext.request.contextPath}/assets/js/login.js"></script>
  </body>
</html>
