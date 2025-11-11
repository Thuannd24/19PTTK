package com.pttk.Servlet;

import com.pttk.DAO.DishDAO;
import com.pttk.Model.Dish;
import com.pttk.Model.Member;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

@WebServlet("/dish")
public class DishServlet extends HttpServlet {

    private final DishDAO dao = new DishDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        if (action == null || action.trim().isEmpty()) {
            action = "list";
        }

        switch (action) {
            case "list":
                // Danh sách món cho nhân viên (quản lý)
                handleList(request, response);
                break;

            case "edit":
                // Xem / sửa chi tiết món cho nhân viên
                handleEdit(request, response);
                break;

            case "select":
                // Khách hàng chọn món theo bàn
                handleSelectForCustomer(request, response);
                break;

            default:
                response.sendRedirect(request.getContextPath() + "/dish?action=list");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        if (action == null) {
            action = "";
        }

        if ("update".equals(action)) {
            handleUpdate(request, response);
        } else {
            response.sendRedirect(request.getContextPath() + "/dish?action=list");
        }
    }

    /**
     * Danh sách món cho nhân viên (có search theo q)
     */
    private void handleList(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String q = request.getParameter("q");
        if (q != null && q.trim().isEmpty()) {
            q = null;
        }

        // getListDish(q): null -> tất cả, có q -> search (tên/ mô tả / category tuỳ
        // DAO)
        List<Dish> dishes = dao.getListDish(q);

        request.setAttribute("dishes", dishes);
        request.setAttribute("q", q != null ? q : "");

        request.getRequestDispatcher("/Employee/ViewEditDish.jsp")
                .forward(request, response);
    }

    /**
     * Form chi tiết / chỉnh sửa món cho nhân viên
     */
    private void handleEdit(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String idStr = request.getParameter("id");

        if (idStr != null && !idStr.trim().isEmpty()) {
            try {
                int id = Integer.parseInt(idStr);
                Dish dish = dao.getDetailDish(id);

                if (dish != null) {
                    request.setAttribute("dish", dish);
                    request.getRequestDispatcher("/Employee/ViewDetailDish.jsp")
                            .forward(request, response);
                    return;
                }
            } catch (NumberFormatException e) {
                e.printStackTrace();
            }
        }

        // Không tìm thấy -> quay lại danh sách
        response.sendRedirect(request.getContextPath() + "/dish?action=list");
    }

    /**
     * Cập nhật / lưu món (nhân viên)
     * Hỗ trợ cả category mới.
     */
    private void handleUpdate(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String idStr = request.getParameter("id");
        String name = request.getParameter("name");
        String category = request.getParameter("category"); // NEW
        String priceStr = request.getParameter("price");
        String description = request.getParameter("description");
        String status = request.getParameter("status");

        Dish dish = new Dish();

        // ID (nếu có) -> update, nếu không -> insert mới (tuỳ saveUpdate implement)
        if (idStr != null && !idStr.trim().isEmpty()) {
            try {
                dish.setId(Integer.parseInt(idStr));
            } catch (NumberFormatException e) {
                dish.setId(0);
            }
        }

        dish.setName(name != null ? name.trim() : null);
        dish.setCategory(category != null ? category.trim() : null);

        try {
            if (priceStr != null && !priceStr.trim().isEmpty()) {
                dish.setPrice(Float.parseFloat(priceStr.trim()));
            } else {
                dish.setPrice(0f);
            }
        } catch (NumberFormatException e) {
            dish.setPrice(0f);
        }

        dish.setDescription(description);
        dish.setStatus(status);

        boolean success = dao.saveUpdate(dish);

        if (success) {
            HttpSession session = request.getSession();
            session.setAttribute("dishUpdateSuccess", "Lưu món thành công!");
            response.sendRedirect(request.getContextPath()
                    + "/dish?action=edit&id=" + dish.getId());
        } else {
            request.setAttribute("errorMsg", "Lưu món thất bại!");
            request.setAttribute("dish", dish);
            request.getRequestDispatcher("/Employee/ViewDetailDish.jsp")
                    .forward(request, response);
        }
    }

    /**
     * Khách hàng chọn món: load danh sách món (theo q nếu có) + số bàn,
     * forward sang Customer/ViewSelectDish.jsp
     */
    private void handleSelectForCustomer(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        Member m = (session != null) ? (Member) session.getAttribute("member") : null;

        // yêu cầu đăng nhập
        if (m == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String table = request.getParameter("table"); // số bàn từ trang chọn bàn
        String q = request.getParameter("q");
        if (q != null && q.trim().isEmpty()) {
            q = null;
        }

        List<Dish> dishes = dao.getAvailableDishes(q);

        request.setAttribute("dishes", dishes);
        request.setAttribute("q", q != null ? q : "");
        request.setAttribute("table", table);

        request.getRequestDispatcher("/Customer/ViewSelectDish.jsp")
                .forward(request, response);
    }
}
