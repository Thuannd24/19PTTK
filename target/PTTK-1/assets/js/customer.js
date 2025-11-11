/* customer.js - Logic giỏ hàng tạm cho khách */
(function () {
  // Đảm bảo APP được khởi tạo đúng
  window.APP = window.APP || {};
  const APP = window.APP;
  const cart = {}; // { dishId: { qty, price, name, desc } }

  // ====== TÌM KIẾM MÓN ======
  window.performSearch = function () {
    const input = document.getElementById("searchInput");
    const query = (input ? input.value : "").toLowerCase().trim();

    document.querySelectorAll("#dishesTable tbody tr").forEach((row) => {
      const searchText = [
        row.dataset.code,
        row.dataset.name,
        row.dataset.category,
      ]
        .join(" ")
        .toLowerCase();

      row.style.display = !query || searchText.includes(query) ? "" : "none";
    });
  };

  // ====== CẬP NHẬT HIỂN THỊ SỐ MÓN ======
  function updateCartCount() {
    const cnt = Object.keys(cart).length;
    document
      .querySelectorAll(".cart-count")
      .forEach((el) => (el.textContent = cnt));
  }

  // ====== THÊM / GỠ MÓN KHI TÍCH CHECKBOX ======
  window.onToggle = function (code) {
    const chk = document.getElementById(`chk-${code}`);
    const row = document.querySelector(
      `#dishesTable tbody tr[data-code="${code}"]`
    );
    if (!row || !chk) return;

    const dishId = parseInt(row.dataset.id, 10);
    const price = parseFloat(row.dataset.price || "0");
    const name = row.dataset.name || "";
    const desc = row.querySelector("td:nth-child(5)")?.textContent.trim() || "";

    const qtyInput = document.getElementById(`qty-${code}`);
    let qty = qtyInput ? parseInt(qtyInput.value, 10) || 1 : 1;

    if (!chk.checked) {
      // Bỏ chọn -> xóa khỏi cart
      delete cart[dishId];
      updateCartCount();
      return;
    }

    if (dishId > 0 && price > 0 && qty > 0) {
      cart[dishId] = { code, qty, price, name, desc };
    } else {
      chk.checked = false;
      alert("Món không hợp lệ.");
    }

    updateCartCount();
  };

  // ====== THAY ĐỔI SỐ LƯỢNG ======
  window.changeQty = function (code, delta) {
    const row = document.querySelector(
      `#dishesTable tbody tr[data-code="${code}"]`
    );
    if (!row) return;

    const dishId = parseInt(row.dataset.id, 10);
    if (!dishId) return;

    const qtyInput = document.getElementById(`qty-${code}`);
    if (!qtyInput) return;

    let qty = parseInt(qtyInput.value, 10) || 1;
    qty += delta;
    if (qty <= 0) qty = 1;
    qtyInput.value = qty;

    const chk = document.getElementById(`chk-${code}`);
    if (chk && chk.checked) {
      const price = parseFloat(row.dataset.price || "0");
      const name = row.dataset.name || "";
      const desc =
        row.querySelector("td:nth-child(5)")?.textContent.trim() || "";

      if (price > 0) {
        cart[dishId] = { code, qty, price, name, desc };
      }
    }

    updateCartCount();
  };

  // ====== GỬI GIỎ QUA SERVER ĐỂ HIỂN THỊ TRANG XÁC NHẬN ======
  window.confirmOrder = function () {
    if (Object.keys(cart).length === 0) {
      alert("Vui lòng chọn ít nhất 1 món.");
      return;
    }

    // Kiểm tra xem APP.contextPath có tồn tại không
    const contextPath = APP.contextPath || "";

    // dishId-qty-price-name-desc | ...
    const parts = [];
    Object.keys(cart).forEach((id) => {
      const item = cart[id];
      const safeName = (item.name || "").replace(/[|\-]/g, " ");
      const safeDesc = (item.desc || "").replace(/[|\-]/g, " ");
      parts.push(
        id +
          "-" +
          item.qty +
          "-" +
          item.price +
          "-" +
          encodeURIComponent(safeName) +
          "-" +
          encodeURIComponent(safeDesc)
      );
    });

    const form = document.createElement("form");
    form.method = "post";
    form.action = contextPath + "/order";

    const act = document.createElement("input");
    act.type = "hidden";
    act.name = "action";
    act.value = "preview";
    form.appendChild(act);

    const tableInput = document.createElement("input");
    tableInput.type = "hidden";
    tableInput.name = "table";
    tableInput.value = APP.table || "T001";
    form.appendChild(tableInput);

    const items = document.createElement("input");
    items.type = "hidden";
    items.name = "items";
    items.value = parts.join("|");
    form.appendChild(items);

    document.body.appendChild(form);
    form.submit();
  };

  // ====== KHỞI TẠO ======
  document.addEventListener("DOMContentLoaded", function () {
    const searchBtn = document.getElementById("btnSearch");
    const searchInput = document.getElementById("searchInput");

    if (searchBtn) {
      searchBtn.addEventListener("click", function (e) {
        e.preventDefault();
        window.performSearch();
      });
    }

    if (searchInput) {
      searchInput.addEventListener("keydown", function (e) {
        if (e.key === "Enter") {
          e.preventDefault();
          window.performSearch();
        }
      });
    }

    // Khởi tạo cart count
    updateCartCount();
  });
})();
