package controller;

import dao.AccountDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import utils.Validation;

@WebServlet(name = "RegisterServlet", urlPatterns = {"/register"})
public class RegisterServlet extends HttpServlet {

    private final AccountDAO accountDAO = new AccountDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("register.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");
        String fullName = request.getParameter("fullName");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");

        // Keep input values to repopulate form on error
        request.setAttribute("email", email);
        request.setAttribute("fullName", fullName);
        request.setAttribute("phone", phone);
        request.setAttribute("address", address);

        if (email == null || email.trim().isEmpty() ||
            password == null || password.trim().isEmpty() ||
            confirmPassword == null || confirmPassword.trim().isEmpty() ||
            fullName == null || fullName.trim().isEmpty()) {
            
            request.setAttribute("error", "Vui lòng điền đầy đủ các trường thông tin bắt buộc.");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }

        if (!Validation.isValidEmail(email)) {
            request.setAttribute("error", "Email không đúng định dạng.");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }

        if (password.length() < 6) {
            request.setAttribute("error", "Mật khẩu phải chứa ít nhất 6 ký tự.");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }

        if (!password.equals(confirmPassword)) {
            request.setAttribute("error", "Mật khẩu xác nhận không trùng khớp.");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }

        if (phone != null && !phone.trim().isEmpty() && !Validation.isValidPhone(phone)) {
            request.setAttribute("error", "Số điện thoại không hợp lệ (phải gồm 10-11 chữ số).");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }

        if (accountDAO.isEmailExist(email)) {
            request.setAttribute("error", "Email này đã được sử dụng.");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }

        String passwordHash = Validation.hashPassword(password);
        boolean success = accountDAO.register(email, passwordHash, fullName, phone, address);

        if (success) {
            request.setAttribute("message", "Đăng ký tài khoản thành công! Vui lòng đăng nhập.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        } else {
            request.setAttribute("error", "Có lỗi xảy ra trong quá trình đăng ký. Vui lòng thử lại.");
            request.getRequestDispatcher("register.jsp").forward(request, response);
        }
    }
}
