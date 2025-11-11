package com.pttk.Servlet;

import com.pttk.DAO.ReservationDAO;
import com.pttk.Model.Member;
import com.pttk.Model.Reservation;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "ReservationServlet", urlPatterns = { "/reservation" })
public class ReservationServlet extends HttpServlet {
    private final ReservationDAO reservationDAO = new ReservationDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // Bắt buộc đăng nhập
        HttpSession session = req.getSession(false);
        Member m = (session != null) ? (Member) session.getAttribute("member") : null;
        if (m == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        // Tìm kiếm theo q — có thể null
        String q = req.getParameter("q");
        if (q != null)
            q = q.trim();
        if (q != null && q.isEmpty())
            q = null;

        // Chỉ lấy bàn của CHÍNH user đang đăng nhập
        List<Reservation> reservations = reservationDAO.getListTable(q, m.getId());

        // Đưa dữ liệu sang view
        req.setAttribute("reservations", reservations);
        req.setAttribute("q", q);
        req.getRequestDispatcher("/Customer/ViewSelectTable.jsp").forward(req, resp);
    }
}
