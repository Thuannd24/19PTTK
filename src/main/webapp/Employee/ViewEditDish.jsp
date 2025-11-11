<%@page contentType="text/html" pageEncoding="UTF-8"%> <%@ page
import="com.pttk.Model.Member, com.pttk.Model.Dish, java.util.List,
java.text.DecimalFormat" %> <% Member m = (Member)
session.getAttribute("member"); List<Dish>
  dishes = (List<Dish
    >) request.getAttribute("dishes"); String q = (String)
    request.getAttribute("q"); if (q == null) q = ""; DecimalFormat vnd = new
    DecimalFormat("#,##0"); %>
    <!DOCTYPE html>
    <html lang="vi">
      <head>
        <meta charset="UTF-8" />
        <title>Quản lý món ăn</title>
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
        <!-- Navbar: trái Quay lại / giữa tiêu đề / phải user + logout -->
        <nav class="navbar navbar-light bg-white shadow-sm">
          <div class="container position-relative">
            <a
              class="navbar-brand fw-bold d-flex align-items-center gap-2"
              href="<%=request.getContextPath()%>/Employee/ViewManageDish.jsp"
            >
              <i class="bi bi-arrow-left-circle text-primary"></i> Quay lại
            </a>

            <!-- Tiêu đề giữa thanh -->
            <div class="position-absolute top-50 start-50 translate-middle">
              <span class="fw-bold" style="font-size: 1.25rem"
                >Quản lý món ăn</span
              >
            </div>

            <div class="d-flex align-items-center ms-auto">
              <span class="me-3 text-muted">
                <i class="bi bi-person-circle me-1"></i>
                <%= m != null ? (m.getName()!=null ? m.getName() :
                m.getUsername()) : "Nhân viên" %>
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

        <div class="content-wrapper py-3">
          <div class="container">
            <!-- Ô tìm kiếm -->
            <div class="info-card p-3 mb-3">
              <div class="search-box">
                <form
                  action="<%=request.getContextPath()%>/dish"
                  method="get"
                  class="mb-0"
                >
                  <input type="hidden" name="action" value="list" />
                  <div class="input-group">
                    <input
                      type="text"
                      name="q"
                      class="form-control"
                      placeholder="Nhập tên món,mã món…"
                      value="<%=q%>"
                    />
                    <button type="submit" class="btn btn-primary btn-pretty">
                      <i class="bi bi-search"></i> Tìm kiếm
                    </button>
                  </div>
                </form>
              </div>
            </div>

            <!-- Bảng món ăn -->
<div class="table-card">
  <div class="table-title">
    <div class="d-flex align-items-center gap-2">
      <i class="bi bi-list-ul text-primary"></i>
      <strong>Danh sách món</strong>
      <span class="text-muted">
        <% if (dishes != null) { %>(<%= dishes.size() %>)<% } %>
      </span>
    </div>
  </div>

  <div class="table-responsive">
    <table class="table table-bordered table-hover align-middle mb-0">
      <thead class="table-light">
        <tr>
          <th class="text-center" style="width:40px;">STT</th>
  <th class="text-center" style="width:80px;">Mã món</th>
  <th class="text-start"  style="width:180px;">Tên món</th>
  <th class="text-start"  style="width:110px;">Thể loại</th>
  <th class="text-start"  style="min-width:110px;">Mô tả</th>
  <th class="text-end"    style="width:140px;">Giá</th>
  <th class="text-center" style="width:140px;">Trạng thái</th>
  <th class="text-center" style="width:160px;">Hành động</th>
</tr>

      </thead>
      <tbody>
<% if (dishes != null && !dishes.isEmpty()) { %>
  <% for (Dish d : dishes) { %>
    <tr>
      <td class="text-center"><%= dishes.indexOf(d) + 1 %></td>
      <!-- Mã món -->
      <td class="text-center fw-bold"><%= d.getId() %></td>

      <!-- Tên món -->
      <td class="fw-bold text-start"><%= d.getName() %></td>

      <!-- Thể loại -->
      <td class="text-start"><%= d.getCategory() != null ? d.getCategory() : "" %></td>

      <!-- Mô tả -->
      <td class="text-start"><%= d.getDescription() != null ? d.getDescription() : "" %></td>

      <!-- Giá: căn phải -->
      <td class="text-end">
        <%= vnd.format(d.getPrice()) %>₫
      </td>

      <!-- Trạng thái: tiếng Việt -->
      <td class="text-center">
        <%
          String st = d.getStatus() != null ? d.getStatus() : "";
          boolean available = "ACTIVE".equalsIgnoreCase(st) || "AVAILABLE".equalsIgnoreCase(st);
          String vnStatus = available ? "Có sẵn" : "Hết món";
        %>
        <span class="<%= available ? "text-success" : "text-secondary" %> fw-bold">
          <%= vnStatus %>
        </span>
      </td>

      <!-- Hành động -->
      <td class="text-center">
        <a class="btn btn-sm btn-outline-primary btn-pretty"
           href="<%=request.getContextPath()%>/dish?action=edit&id=<%= d.getId() %>">
          <i class="bi bi-eye"></i> Xem chi tiết
        </a>
      </td>
    </tr>
  <% } %>
<% } else { %>
  <tr>
    <!-- CHÚ Ý: hiện đang có 7 cột, nên colspan="7" -->
    <td colspan="7" class="text-center text-muted py-4">
      Không có dữ liệu. Hãy nhập từ khóa và nhấn <strong>Tìm kiếm</strong>.
    </td>
  </tr>
<% } %>
</tbody>

    </table>
  </div>
</div>

          </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
      </body>
    </html> </Dish
></Dish>
