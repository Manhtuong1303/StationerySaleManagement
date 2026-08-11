package controller;

import dao.UserDAO;
import dto.Account;
import dto.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import utils.Validation;

@WebServlet(name = "ProfileServlet", urlPatterns = {"/profile"})
public class ProfileServlet extends HttpServlet {

    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        if (session.getAttribute("account") == null) {
            response.sendRedirect("login");
            return;
        }
        request.getRequestDispatcher("profile.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        Account account = (Account) session.getAttribute("account");
        User user = (User) session.getAttribute("user");

        if (account == null || user == null) {
            response.sendRedirect("login");
            return;
        }

        String fullName = request.getParameter("fullName");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");
        String avatar = request.getParameter("avatar");

        if (fullName == null || fullName.trim().isEmpty()) {
            request.setAttribute("error", "Họ và tên không được để trống.");
            request.getRequestDispatcher("profile.jsp").forward(request, response);
            return;
        }

        if (phone != null && !phone.trim().isEmpty() && !Validation.isValidPhone(phone)) {
            request.setAttribute("error", "Số điện thoại không hợp lệ (phải gồm 10-11 chữ số).");
            request.getRequestDispatcher("profile.jsp").forward(request, response);
            return;
        }

        // Set values to user object
        user.setFullName(fullName.trim());
        user.setPhone(phone != null ? phone.trim() : "");
        user.setAddress(address != null ? address.trim() : "");
        if (avatar != null && !avatar.trim().isEmpty()) {
            user.setAvatar(avatar.trim());
        }

        boolean success = userDAO.updateUser(user);

        if (success) {
            session.setAttribute("user", user); // update session
            request.setAttribute("message", "Cập nhật thông tin cá nhân thành công!");
        } else {
            request.setAttribute("error", "Đã xảy ra lỗi khi cập nhật thông tin.");
        }
        request.getRequestDispatcher("profile.jsp").forward(request, response);
    }
}
