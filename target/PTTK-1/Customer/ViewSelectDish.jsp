<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.pttk.Model.Member"%>
<%@page import="com.pttk.Model.Dish"%>
<%@page import="java.util.List"%>
<!DOCTYPE html>
<html lang="vi">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Tìm món ăn</title>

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
  <body>
    <%
      Member m = (Member) session.getAttribute("member");

      String table = (String) request.getAttribute("table");
      if (table == null || table.trim().isEmpty()) {
          table = request.getParameter("table");
      }
      if (table == null || table.trim().isEmpty()) {
          table = "T001";
      }

      String q = (String) request.getAttribute("q");
      if (q == null) q = request.getParameter("q");
      if (q == null) q = "";

      List<Dish> dishes = (List<Dish>) request.getAttribute("dishes");

      String customerName = "Khách";
      if (m != null) {
          customerName = (m.getName() != null && !m.getName().isEmpty())
                  ? m.getName()
                  : m.getUsername();
      }
    %>

    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm">
      <div class="container">
        <a
          class="navbar-brand fw-bold d-flex align-items-center gap-2"
          href="<%=request.getContextPath()%>/reservation"
        >
          <i class="bi bi-arrow-left-circle text-primary"></i>
          <span>Quay lại</span>
        </a>
        <div class="position-absolute top-50 start-50 translate-middle">
              <span class="fw-bold" style="font-size: 1.25rem"
                >Đặt món</span
              >
            </div>
        <div class="d-flex align-items-center ms-auto">
          <span class="me-3 text-muted">
            <i class="bi bi-person-circle me-1"></i>
            <%= customerName %>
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

    <div class="content-wrapper py-4">
      <div class="container">

        <!-- Tiêu đề -->
        <div class="text-center mb-3">
          <h1 class="fw-bold">Tìm món ăn</h1>
        </div>

        <!-- Info pill -->
        <div class="d-flex justify-content-center mb-3">
          <div class="info-pill">
            <div class="item">
              <i class="bi bi-person-fill text-primary"></i>
              <span class="label">Khách hàng:</span>
              <strong><%= customerName %></strong>
            </div>
            <div class="sep"></div>
            <div class="item">
              <i class="bi bi-table text-success"></i>
              <span class="label">Số bàn:</span>
              <strong><%= table %></strong>
            </div>
          </div>
        </div>

        <!-- Ô tìm kiếm -->
        <div class="row justify-content-center mb-4">
          <div class="col-md-6">
            <form
              method="get"
              action="<%=request.getContextPath()%>/dish"
              class="input-group"
            >
              <input type="hidden" name="action" value="select" />
              <input type="hidden" name="table" value="<%= table %>" />
              <input
                id="searchInput"
                name="q"
                type="text"
                class="form-control"
                placeholder="Nhập tên món ăn hoặc thể loại..."
                value="<%= q %>"
              />
              <button class="btn btn-secondary" type="submit">
                <i class="bi bi-search me-1"></i> Tìm kiếm món
              </button>
            </form>
          </div>
        </div>

        <!-- Thanh xác nhận -->
        <div class="d-flex justify-content-end align-items-center mb-3">
          <button
            class="btn btn-primary btn-pretty d-flex align-items-center"
            onclick="confirmOrder()"
          >
            <i class="bi bi-check-circle"></i>
            <span>Xác nhận đặt món</span>
          </button>
          <span class="ms-3 text-muted">
            Đã chọn:
            <strong class="cart-count">0</strong>
          </span>
        </div>

        <!-- Bảng món -->
        <div class="table-card">
          <div class="table-title">
            <div class="d-flex align-items-center">
              <i class="bi bi-list-ul me-2"></i>
              <strong>Danh sách món</strong>
            </div>
            <span class="text-muted small">Chọn món &amp; số lượng</span>
          </div>

          <div class="table-responsive">
            <table
              class="table table-hover table-bordered align-middle mb-0"
              id="dishesTable"
            >
              <thead class="table-light">
                <tr>
                  <th class="text-center" style="width: 70px">Chọn</th>
                  <th class="text-center" style="width: 90px">Mã</th>
                  <th style="width: 200px">Tên món</th>
                  <th style="width: 150px">Thể loại</th>
                  <th>Mô tả</th>
                  <th class="text-end" style="width: 120px">Giá</th>
                  <th class="text-center" style="width: 150px">Số lượng</th>
                </tr>
              </thead>
              <tbody>
                <%
                  if (dishes == null || dishes.isEmpty()) {
                %>
                  <tr>
                    <td colspan="7" class="text-center text-muted py-4">
                      Không có món ăn nào.
                    </td>
                  </tr>
                <%
                  } else {
                    for (Dish d : dishes) {
                        String code = String.valueOf(d.getId());  // <-- KHÔNG còn "D"
                        String cat  = d.getCategory() != null ? d.getCategory() : "";
                %>
                  <tr
  data-code="<%= code %>"
  data-name="<%= d.getName() %>"
  data-category="<%= cat %>"
  data-id="<%= d.getId() %>"
  data-price="<%= d.getPrice() %>"
>

                    <!-- Chọn -->
                    <td class="text-center">
                      <input
                        id="chk-<%= code %>"
                        type="checkbox"
                        onchange="onToggle('<%= code %>')"
                      />
                    </td>

                    <!-- Mã -->
                    <td class="text-center">
                      <span class=" text-dark ">
                        <%= code %>
                      </span>
                    </td>

                    <!-- Tên món -->
                    <td><strong><%= d.getName() %></strong></td>

                    <!-- Thể loại -->
                    <td>
                      <span class="badge bg-secondary-subtle text-dark border">
                        <%= cat %>
                      </span>
                    </td>

                    <!-- Mô tả -->
                    <td><%= d.getDescription() != null ? d.getDescription() : "" %></td>

                    <!-- Giá -->
                    <td class="text-end">
                      <%
                        float price = d.getPrice();
                        String priceStr = price > 0
                            ? String.format("%,.0f", (double) price).replace(",", ".") + "₫"
                            : "";
                      %>
                      <span class="fw-semibold"><%= priceStr %></span>
                    </td>

                    <!-- Số lượng -->
                    <td class="text-center">
                      <div class="input-group input-group-sm justify-content-center">
                        <button
                          class="btn btn-outline-secondary"
                          type="button"
                          onclick="changeQty('<%= code %>', -1)"
                        >
                          -
                        </button>
                        <input
                          id="qty-<%= code %>"
                          class="form-control form-control-sm text-center"
                          style="max-width: 60px"
                          value="1"
                          readonly
                        />
                        <button
                          class="btn btn-outline-secondary"
                          type="button"
                          onclick="changeQty('<%= code %>', 1)"
                        >
                          +
                        </button>
                      </div>
                    </td>
                  </tr>
                <%
                    }
                  }
                %>
              </tbody>
            </table>
          </div>
        </div>
      </div>
    </div>

    <!-- JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <script>
      window.APP = window.APP || {};
      window.APP.table = "<%= table %>";
      window.APP.customer = "<%= customerName %>";
      window.APP.customerId = "<%= (m != null) ? m.getId() : 0 %>";
      window.APP.contextPath = "<%=request.getContextPath()%>";
    </script>
    <script src="<%=request.getContextPath()%>/assets/js/customer.js"></script>
  </body>
</html>
