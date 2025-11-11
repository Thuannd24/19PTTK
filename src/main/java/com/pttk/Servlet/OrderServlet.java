package com.pttk.Servlet;

import com.pttk.DAO.OrderDAO;
import com.pttk.DAO.OrderDetailDAO;
import com.pttk.Model.Member;
import com.pttk.Model.Order;
import com.pttk.Model.OrderDetail;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.net.URLDecoder;
import java.nio.charset.StandardCharsets;
import java.sql.Date;
import java.util.*;

/**
 * Servlet đặt món online - 3 action: preview, submit, updateCart
 */
@WebServlet(name = "OrderServlet", urlPatterns = { "/order" })
public class OrderServlet extends HttpServlet {

    private final OrderDAO orderDAO = new OrderDAO();
    private final OrderDetailDAO orderDetailDAO = new OrderDetailDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        Member m = (session != null) ? (Member) session.getAttribute("member") : null;
        if (m == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        String action = req.getParameter("action");
        switch (action != null ? action : "") {
            case "preview":
                handlePreview(req, resp, session);
                break;
            case "submit":
                handleSubmit(req, resp, session, m);
                break;
            case "updateCart":
                handleUpdateCart(req, resp, session);
                break;
            default:
                resp.sendRedirect(req.getContextPath() + "/");
        }
    }

    // STEP 1: Chọn món → Trang xác nhận
    private void handlePreview(HttpServletRequest req, HttpServletResponse resp,
            HttpSession session) throws IOException, ServletException {

        String itemsStr = req.getParameter("items");
        String table = req.getParameter("table");
        if (table == null || table.trim().isEmpty())
            table = "T001";

        List<Map<String, Object>> newItems = parsePreviewItems(itemsStr);
        if (newItems.isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/Customer/ViewSelectDish.jsp?table=" + table);
            return;
        }

        // Kiểm tra xem có đổi bàn không
        String currentTable = (String) session.getAttribute("cartTable");
        @SuppressWarnings("unchecked")
        List<Map<String, Object>> cart = (List<Map<String, Object>>) session.getAttribute("cart");

        // Nếu đổi bàn hoặc chưa có cart → Tạo cart mới
        // Nếu cùng bàn → Merge với cart cũ
        if (currentTable == null || !currentTable.equals(table) || cart == null) {
            cart = newItems; // Reset cart cho bàn mới
        } else {
            cart = mergeCartItems(cart, newItems); // Merge nếu cùng bàn
        }

        session.setAttribute("cart", cart);
        session.setAttribute("cartTable", table);
        req.getRequestDispatcher("/Customer/ViewOrderConfirmation.jsp").forward(req, resp);
    }

    // Merge món mới với cart cũ
    private List<Map<String, Object>> mergeCartItems(List<Map<String, Object>> cart,
            List<Map<String, Object>> newItems) {
        for (Map<String, Object> newItem : newItems) {
            int newDishId = (Integer) newItem.get("dishId");
            int newQty = (Integer) newItem.get("qty");

            boolean found = false;
            for (Map<String, Object> existing : cart) {
                if ((Integer) existing.get("dishId") == newDishId) {
                    existing.put("qty", (Integer) existing.get("qty") + newQty);
                    found = true;
                    break;
                }
            }
            if (!found)
                cart.add(newItem);
        }
        return cart;
    }

    // STEP 2: Lưu đơn hàng
    private void handleSubmit(HttpServletRequest req, HttpServletResponse resp,
            HttpSession session, Member m) throws IOException, ServletException {

        @SuppressWarnings("unchecked")
        List<Map<String, Object>> cart = (List<Map<String, Object>>) session.getAttribute("cart");
        String table = (String) session.getAttribute("cartTable");

        if (table == null)
            table = "T001";
        if (cart == null || cart.isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/Customer/ViewSelectDish.jsp?table=" + table);
            return;
        }

        // Lưu DB
        int orderId = saveOrder(m, table, cart);
        if (orderId <= 0 || !saveOrderDetails(orderId, cart)) {
            resp.sendError(500, "Không thể lưu đơn hàng.");
            return;
        }

        // Xóa cart và hiển thị thành công
        session.removeAttribute("cart");
        session.removeAttribute("cartTable");

        req.setAttribute("orderSuccess", true);
        req.setAttribute("orderId", orderId);
        req.setAttribute("table", table);
        req.getRequestDispatcher("/Customer/ViewOrderConfirmation.jsp").forward(req, resp);
    }

    // STEP 3: Xóa món khỏi session
    private void handleUpdateCart(HttpServletRequest req, HttpServletResponse resp,
            HttpSession session) throws IOException {

        try {
            int dishId = Integer.parseInt(req.getParameter("dishId"));
            @SuppressWarnings("unchecked")
            List<Map<String, Object>> cart = (List<Map<String, Object>>) session.getAttribute("cart");

            if (cart != null && "remove".equals(req.getParameter("operation"))) {
                cart.removeIf(item -> (Integer) item.get("dishId") == dishId);
                session.setAttribute("cart", cart);
            }
            resp.setStatus(200);
        } catch (Exception e) {
            resp.setStatus(400);
        }
    }

    // Parse "dishId-qty-price-name-desc|..."
    private List<Map<String, Object>> parsePreviewItems(String itemsStr) {
        List<Map<String, Object>> list = new ArrayList<>();
        if (itemsStr == null || itemsStr.trim().isEmpty())
            return list;

        for (String row : itemsStr.split("\\|")) {
            String[] cols = row.split("-");
            if (cols.length < 3)
                continue;

            try {
                int dishId = Integer.parseInt(cols[0]);
                int qty = Integer.parseInt(cols[1]);
                double price = Double.parseDouble(cols[2]);

                if (dishId > 0 && qty > 0 && price > 0) {
                    Map<String, Object> item = new HashMap<>();
                    item.put("dishId", dishId);
                    item.put("qty", qty);
                    item.put("price", price);
                    item.put("name", cols.length >= 4 ? URLDecoder.decode(cols[3], StandardCharsets.UTF_8) : "");
                    item.put("description", cols.length >= 5 ? URLDecoder.decode(cols[4], StandardCharsets.UTF_8) : "");
                    list.add(item);
                }
            } catch (Exception ignore) {
            }
        }
        return list;
    }

    // Lưu đơn hàng chính
    private int saveOrder(Member m, String table, List<Map<String, Object>> cart) {
        float total = 0f;
        for (Map<String, Object> item : cart) {
            total += (float) ((Integer) item.get("qty") * (Double) item.get("price"));
        }

        Order order = new Order();
        order.setTotalAmount(total);
        order.setOrderDate(new Date(System.currentTimeMillis()));
        order.setStatus("PENDING");
        order.setOrderChannel("ONLINE");
        order.setNote("Đặt tại bàn " + table);
        order.setTblCustomerid(m.getId());

        return orderDAO.saveOrder(order);
    }

    // Lưu chi tiết đơn hàng
    private boolean saveOrderDetails(int orderId, List<Map<String, Object>> cart) {
        List<OrderDetail> details = new ArrayList<>();

        for (Map<String, Object> item : cart) {
            int dishId = (Integer) item.get("dishId");
            int qty = (Integer) item.get("qty");

            if (dishId > 0 && qty > 0) {
                OrderDetail detail = new OrderDetail();
                detail.setTblOrderid(orderId);
                detail.setTblDishid(dishId);
                detail.setQuantity(qty);
                details.add(detail);
            }
        }

        return !details.isEmpty() && orderDetailDAO.saveListOrder(orderId, details);
    }

}
