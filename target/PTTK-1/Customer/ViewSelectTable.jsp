<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.pttk.Model.Member"%>
<%@page import="com.pttk.Model.Reservation"%>
<%@page import="java.util.List"%>
<%@ page import="java.text.SimpleDateFormat" %>

<%
    SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy");
%>
<!DOCTYPE html>
<html lang="vi">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Chọn bàn</title>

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
      List<Reservation> reservations =
          (List<Reservation>) request.getAttribute("reservations");
      String q = (String) request.getAttribute("q");
      if (q == null) q = request.getParameter("q");
      if (q == null) q = "";
    %>

    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm">
      <div class="container">
        <!-- Quay lại -->
        <a
          class="navbar-brand fw-bold"
          href="<%=request.getContextPath()%>/Customer/ViewMainCustomer.jsp"
        >
          <i class="bi bi-arrow-left-circle text-primary"></i> Quay lại
        </a>

         <div class="position-absolute top-50 start-50 translate-middle">
              <span class="fw-bold" style="font-size: 1.25rem"
                >Đặt món</span
              >
            </div>

        <!-- Thông tin user + Đăng xuất (bên phải) -->
        <div class="d-flex align-items-center ms-auto">
          <span class="me-3 text-muted">
            <i class="bi bi-person-circle"></i>
            <%= m != null
                  ? (m.getName() != null ? m.getName() : m.getUsername())
                  : "Khách" %>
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

    <main class="py-4">
      <div class="container">
        <h1 class="page-title mb-3">
          Chọn Bàn Đã Đặt
        </h1>

        <!-- Tìm kiếm -->
        <div class="search-card mb-3">
          <form
            method="get"
            action="<%=request.getContextPath()%>/reservation"
            class="row g-2 justify-content-center"
          >
            <div class="col-12 col-md-6">
              <div class="input-group">
                <input
                  id="searchInput"
                  name="q"
                  type="text"
                  value="<%= q %>"
                  class="form-control"
                  placeholder="Nhập tên khách hàng hoặc số điện thoại..."
                />
                <button type="submit" class="btn btn-secondary">
                  <i class="bi bi-search me-1"></i>Tìm kiếm bàn
                </button>
              </div>
            </div>
          </form>
        </div>

        <!-- Danh sách bàn -->
        <div class="table-card">
          <div
            class="table-title d-flex justify-content-between align-items-center"
          >
            <div class="d-flex align-items-center">
              <i class="bi bi-list-ul me-2"></i>
              <strong>Danh sách đặt bàn của bạn</strong>
            </div>
            <span class="text-muted small">Chọn bàn để đặt món</span>
          </div>

          <div class="table-responsive">
  <table class="table table-bordered table-hover align-middle mb-0">
    <thead class="table-light">
      <tr>
        <th class="text-center" style="width: 40px;">TT</th>
        <th class="text-center" style="width: 60px;">ID KH</th>
        <th class="text-start"  style="width: 180px;">Khách hàng</th>
        <th class="text-center" style="width: 80px;">Số bàn</th>
        <th class="text-center" style="width: 140px;">Thời gian đặt bàn</th>
        <th class="text-center" style="width: 160px;">Trạng thái đặt bàn</th>
        <th class="text-center" style="width: 140px;">Thao tác</th>
      </tr>
    </thead>
    <tbody>
      <%
        if (reservations == null || reservations.isEmpty()) {
      %>
        <tr>
          <td colspan="7" class="text-center text-muted py-4">
            Không có đặt bàn nào.
          </td>
        </tr>
      <%
        } else {
          int index = 1;
          for (Reservation r : reservations) {
      %>
        <tr>
          <!-- STT -->
          <td class="text-center"><%= index++ %></td>

          <!-- ID khách hàng -->
          <td class="text-center"><%= r.getTblCustomerid() %></td>

          <!-- Tên khách hàng -->
          <td class="text-start">
            <%= m != null
                  ? (m.getName() != null && !m.getName().isEmpty()
                        ? m.getName()
                        : m.getUsername())
                  : "Khách" %>
          </td>

          <!-- Số bàn -->
          <td class="text-center">
            
              <%= r.getTblTableid() %>
           
          </td>

          <!-- Thời gian đặt: dd/MM/yyyy HH:mm -->
          <td class="text-center">
            <%
              if (r.getReservationTime() != null) {
                out.print(sdf.format(r.getReservationTime()));
              } else {
                out.print("");
              }
            %>
          </td>

          <!-- Trạng thái: tiếng Việt -->
          <td class="text-center">
            <%
              String status = r.getStatus() != null ? r.getStatus() : "";
              String label;
              String badgeClass;

              if ("confirmed".equalsIgnoreCase(status)) {
                label = "Đã xác nhận";
                badgeClass = "text-success";
              } else if ("pending".equalsIgnoreCase(status)) {
                label = "Chờ xác nhận";
                badgeClass = "text-warning ";
              }  else {
                label = status.isEmpty() ? "Không rõ" : status;
                badgeClass = "text-secondary";
              }
            %>
            <span class="badge <%= badgeClass %>" style="font-size:large;"><%= label %></span>
          </td>
                    <!-- Nút Đặt món (style giống Xem chi tiết) -->
                    <td class="text-center">
                      <a
  class="btn btn-sm btn-outline-primary btn-pretty d-inline-flex align-items-center gap-1"
  href="<%=request.getContextPath()%>/dish?action=select&table=<%= r.getTblTableid() %>"
>
  <i class="bi bi-bag-plus"></i>
  <span>Đặt món</span>
</a>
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
    </main>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
  </body>
</html>
