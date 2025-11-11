package com.pttk.Servlet;

import com.pttk.DAO.MemberDAO;
import com.pttk.Model.Member;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet(name = "LoginServlet", urlPatterns = { "/login" })
public class LoginServlet extends HttpServlet {
    private MemberDAO memberDAO = new MemberDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String username = req.getParameter("username");
        String password = req.getParameter("password");

        // Gọi DAO với username/password; DAO sẽ kiểm tra và chỉ tạo Member nếu xác thực
        Member found = memberDAO.checkLogin(username, password);
        if (found != null) {
            HttpSession session = req.getSession();
            session.setAttribute("member", found);
            // Kiểm tra xem account này có phải nhân viên không (tblEmployee)
            boolean isEmp = memberDAO.isEmployee(found.getId());
            if (isEmp) {
                resp.sendRedirect(req.getContextPath() + "/Employee/ViewMainEmployee.jsp");
            } else {
                resp.sendRedirect(req.getContextPath() + "/Customer/ViewMainCustomer.jsp");
            }
        } else {
            req.setAttribute("error", "Sai tên đăng nhập hoặc mật khẩu");
            req.getRequestDispatcher("/Login.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // If user already logged in, redirect to their area
        HttpSession session = req.getSession(false);
        if (session != null) {
            com.pttk.Model.Member m = (com.pttk.Model.Member) session.getAttribute("member");
            if (m != null) {
                boolean isEmp = memberDAO.isEmployee(m.getId());
                if (isEmp) {
                    resp.sendRedirect(req.getContextPath() + "/Employee/ViewMainEmployee.jsp");
                    return;
                } else {
                    resp.sendRedirect(req.getContextPath() + "/Customer/ViewMainCustomer.jsp");
                    return;
                }
            }
        }
        req.getRequestDispatcher("/Login.jsp").forward(req, resp);
    }
}
