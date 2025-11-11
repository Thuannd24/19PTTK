<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.pttk.Model.Member, java.util.*, java.text.*"%>
<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8" />
  <title>Xác nhận đặt món</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
  <link href="<%=request.getContextPath()%>/assets/css/customer.css" rel="stylesheet" />
</head>
<body>
<%
    Member m = (Member) session.getAttribute("member");
    String customerName = (m != null && m.getName() != null && !m.getName().isEmpty()) 
        ? m.getName() : (m != null ? m.getUsername() : "Khách");

    Boolean orderSuccess = (Boolean) request.getAttribute("orderSuccess");
    Integer orderId = (Integer) request.getAttribute("orderId");
    String table = (String) request.getAttribute("table");
    
    @SuppressWarnings("unchecked")
    List<Map<String,Object>> cart = (List<Map<String,Object>>) session.getAttribute("cart");
    
    if (table == null || table.trim().isEmpty()) {
        table = (String) session.getAttribute("cartTable");
        if (table == null) table = "T001";
    }

    String todayStr = new SimpleDateFormat("dd/MM/yyyy").format(new Date());
    DecimalFormat fmt = new DecimalFormat("#,##0");

    double total = 0.0;
    int itemCount = 0;
    if (cart != null) {
        for (Map<String,Object> r : cart) {
            try {
                double price = ((Number) r.get("price")).doubleValue();
                int qty = ((Number) r.get("qty")).intValue();
                if (qty > 0 && price > 0) {
                    total += price * qty;
                    itemCount++;
                }
            } catch (Exception ignore) {}
        }
    }
%>

<nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm">
  <div class="container-fluid">
    <a class="navbar-brand fw-bold" href="<%=request.getContextPath()%>/Customer/ViewSelectDish.jsp?table=<%= table %>">
      <i class="bi bi-arrow-left-circle text-primary"></i> Quay lại
    </a>
    <div class="position-absolute top-50 start-50 translate-middle">
              <span class="fw-bold" style="font-size: 1.25rem"
                >Đặt món</span
              >
            </div>
    <div class="d-flex align-items-center ms-auto">
      <span class="me-3 text-muted"><i class="bi bi-person-circle"></i> <%= customerName %></span>
      <a class="btn btn-outline-danger btn-sm" href="<%=request.getContextPath()%>/logout">
        <i class="bi bi-box-arrow-right"></i> Đăng xuất
      </a>
    </div>
  </div>
</nav>

<div class="content-wrapper py-4">
  <div class="container">
    
    <!-- Thông báo thành công -->
    <% if (orderSuccess != null && orderSuccess) { %>
      <div class="alert alert-success alert-dismissible fade show mb-4" role="alert">
        <div class="d-flex align-items-center">
          <i class="bi bi-check-circle-fill me-3" style="font-size: 1.5rem;"></i>
          <div class="flex-grow-1">
            <h5 class="alert-heading mb-1">🎉 Đặt món thành công!</h5>
            <p class="mb-1">Cảm ơn bạn đã sử dụng dịch vụ. 
              <% if (orderId != null) { %>Mã đơn hàng: <strong>#<%= orderId %></strong><% } %>
            </p>
            <small class="text-muted">Đơn hàng đang được xử lý...</small>
          </div>
        </div>
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
      </div>
      
      <div class="text-center mb-4">
        <a class="btn btn-primary btn-lg rounded-pill px-4" 
           href="<%=request.getContextPath()%>/Customer/ViewMainCustomer.jsp">
          <i class="bi bi-house-door me-2"></i>Quay về trang chính
        </a>
      </div>
      
    <% } else { %>
    
      <h1 class="page-title"><i class="bi bi-cart-check me-2"></i>Xác Nhận Đặt Món</h1>
      <!-- Info và buttons -->
      <div class="d-flex justify-content-center mb-3">
        <div class="info-pill">
          <div class="item"><i class="bi bi-person-fill text-primary"></i><span class="label">Khách:</span><strong><%= customerName %></strong></div>
          <div class="sep"></div>
          <div class="item"><i class="bi bi-table text-success"></i><span class="label">Bàn:</span><strong><%= table %></strong></div>
          <div class="sep"></div>
          <div class="item"><i class="bi bi-calendar-event text-warning"></i><span class="label">Ngày:</span><strong><%= todayStr %></strong></div>
        </div>
      </div>

      <div class="d-flex justify-content-end align-items-center mb-3" style="gap:.75rem">
        <a class="btn btn-light border btn-pretty" href="<%=request.getContextPath()%>/Customer/ViewSelectDish.jsp?table=<%= table %>">
          <i class="bi bi-plus-circle"></i> Đặt thêm món
        </a>
        <button class="btn btn-primary btn-pretty" onclick="submitOrder()">
          <i class="bi bi-check-circle"></i> Xác nhận đặt món
        </button>
      </div>
    <% } %>

    <!-- Bảng cart -->
    <%
      if (orderSuccess == null || !orderSuccess) {
        if (cart == null || cart.isEmpty() || itemCount == 0) {
    %>
          <div class="alert alert-warning">
            <i class="bi bi-exclamation-triangle me-2"></i>Chưa có món nào. Vui lòng quay lại chọn món.
          </div>
    <%
        } else {
    %>

    <div class="table-card">
      <div class="table-title">
        <div class="d-flex align-items-center">
          <i class="bi bi-list-ul me-2"></i><strong>Danh sách món đã chọn</strong>
        </div>
        <span class="badge text-bg-secondary">Món: <span id="itemCount"><%= itemCount %></span></span>
      </div>

      <div class="table-responsive">
        <table class="table table-hover table-bordered align-middle mb-0" id="orderTable">
          <thead class="table-light">
  <tr>
    <th class="text-center" style="width:60px">TT</th>
    <th class="text-start"  style="min-width:200px">Tên món</th>
    <th class="text-start">Mô tả</th>
    <th class="text-end"   style="width:130px">Giá bán</th>
    <th class="text-center" style="width:110px">SL</th>
    <th class="text-end"   style="width:150px">Thành tiền</th>
    <th class="text-center" style="width:110px">Hành động</th>
  </tr>
</thead>
<tbody>
  <%
    int idx = 1;
    for (Map<String,Object> r : cart) {
      try {
        double price = ((Number) r.get("price")).doubleValue();
        int qty = ((Number) r.get("qty")).intValue();
        if (qty <= 0 || price <= 0) continue;

        int dishId = ((Number) r.get("dishId")).intValue();
        String name = (String) r.get("name");
        String desc = (String) r.get("description");
        double line = price * qty;
  %>
    <tr data-id="<%= dishId %>" data-price="<%= price %>">
      <td class="text-center stt"><%= idx++ %></td>
      <td class="text-start"><strong><%= name %></strong></td>
      <td class="text-start"><%= desc != null ? desc : "" %></td>
      <td class="text-end unit-price"><strong><%= fmt.format(price) %>₫</strong></td>
      <td class="text-center">
        <strong class="qty-badge"><%= qty %></strong>
      </td>
      <td class="text-end line-total">
        <strong class="text-success"><%= fmt.format(line) %>₫</strong>
      </td>
      <td class="text-center">
        <button type="button"
                class="btn btn-sm btn-outline-warning rounded-pill"
                onclick="removeRow(this)">
          <i class="bi bi-trash"></i> Xóa
        </button>
      </td>
    </tr>
  <%
      } catch (Exception ignore) {}
    }
  %>
</tbody>
        </table>
      </div>
    </div>

    <div class="d-flex justify-content-end mt-3">
      <div class="total-right">
        <i class="bi bi-cash-stack me-2"></i>Tổng tiền: <strong><span id="totalAmount"><%= fmt.format(total) %></span>₫</strong>
      </div>
    </div>

    <%
        }
      }
    %>

    <% if (orderSuccess == null || !orderSuccess) { %>
      <form id="orderForm" method="post" action="<%=request.getContextPath()%>/order">
        <input type="hidden" name="action" value="submit">
        <input type="hidden" name="items" id="itemsField">
      </form>
    <% } %>

  </div>
</div>

<script>
  // Hàm tổng hợp xử lý cart
  function handleCart() {
    const rows = document.querySelectorAll("#orderTable tbody tr");
    let total = 0, idx = 1;

    rows.forEach((row) => {
      const sttEl = row.querySelector(".stt strong");
      const price = parseFloat(row.dataset.price || "0");
      const qty = parseInt(row.querySelector(".qty-badge")?.textContent || "0", 10);

      if (sttEl) sttEl.textContent = idx++;
      
      if (qty > 0 && price > 0) {
        const lineTotal = price * qty;
        total += lineTotal;
        const lineTotalEl = row.querySelector(".line-total strong");
        if (lineTotalEl) lineTotalEl.textContent = (lineTotal || 0).toLocaleString("vi-VN") + "₫";
      }
    });

    const totalEl = document.getElementById("totalAmount");
    const countEl = document.getElementById("itemCount");
    if (totalEl) totalEl.textContent = (total || 0).toLocaleString("vi-VN");
    if (countEl) countEl.textContent = rows.length;
  }

  // Xóa món
  function removeRow(btn) {
    const row = btn.closest("tr");
    const dishId = row?.dataset.id;
    
    if (dishId) {
      fetch('<%=request.getContextPath()%>/order', {
        method: 'POST',
        headers: {'Content-Type': 'application/x-www-form-urlencoded'},
        body: 'action=updateCart&dishId=' + dishId + '&operation=remove'
      });
    }
    
    row?.remove();
    handleCart();
    
    if (document.querySelectorAll("#orderTable tbody tr").length === 0) {
      alert("Bạn đã xóa hết món. Vui lòng quay lại để chọn món.");
    }
  }

  // Đặt món
  function submitOrder() {
    if (document.querySelectorAll("#orderTable tbody tr").length === 0) {
      alert("Chưa có món nào trong giỏ. Vui lòng quay lại chọn món.");
      return;
    }
    document.getElementById("orderForm").submit();
  }

  document.addEventListener("DOMContentLoaded", handleCart);
</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
