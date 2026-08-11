package controller;

import dao.AccountDAO;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "ResetPasswordServlet", urlPatterns = {"/reset-password"})
public class ResetPasswordServlet extends HttpServlet {
    
    private AccountDAO accountDAO;
    
    @Override
    public void init() throws ServletException {
        super.init();
        accountDAO = new AccountDAO();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String resetCode = request.getParameter("resetCode");
        String newPassword = request.getParameter("newPassword");
        String confirmPassword = request.getParameter("confirmPassword");
        
        String sessionResetCode = (String) request.getSession().getAttribute("resetCode");
        String resetEmail = (String) request.getSession().getAttribute("resetEmail");
        Long resetCodeTime = (Long) request.getSession().getAttribute("resetCodeTime");
        
        // Kiểm tra mã hết hạn (15 phút)
        long timeDiff = System.currentTimeMillis() - (resetCodeTime != null ? resetCodeTime : 0);
        if (timeDiff > 15 * 60 * 1000) {
            request.setAttribute("error", "Mã xác nhận đã hết hạn. Vui lòng thử lại!");
            request.getRequestDispatcher("forgotPassword.jsp").forward(request, response);
            return;
        }
        
        // Kiểm tra mã xác nhận
        if (!resetCode.equals(sessionResetCode)) {
            request.setAttribute("error", "Mã xác nhận không đúng!");
            request.getRequestDispatcher("forgotPassword.jsp").forward(request, response);
            return;
        }
        
        // Kiểm tra mật khẩu trùng khớp
        if (!newPassword.equals(confirmPassword)) {
            request.setAttribute("error", "Mật khẩu không trùng khớp!");
            request.getRequestDispatcher("forgotPassword.jsp").forward(request, response);
            return;
        }
        
        // Kiểm tra độ dài mật khẩu
        if (newPassword.length() < 6) {
            request.setAttribute("error", "Mật khẩu phải có ít nhất 6 ký tự!");
            request.getRequestDispatcher("forgotPassword.jsp").forward(request, response);
            return;
        }
        
        // Hash mật khẩu
        String passwordHash = hashPassword(newPassword);
        
        // Cập nhật mật khẩu
        if (accountDAO.updatePassword(resetEmail, passwordHash)) {
            // Xóa session
            request.getSession().removeAttribute("resetCode");
            request.getSession().removeAttribute("resetEmail");
            request.getSession().removeAttribute("resetCodeTime");
            
            request.setAttribute("success", "Mật khẩu đã được thay đổi thành công! Vui lòng đăng nhập.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        } else {
            request.setAttribute("error", "Có lỗi xảy ra khi cập nhật mật khẩu. Vui lòng thử lại!");
            request.getRequestDispatcher("forgotPassword.jsp").forward(request, response);
        }
    }
    
    private String hashPassword(String password) {
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] hash = md.digest(password.getBytes(StandardCharsets.UTF_8));
            StringBuilder hexString = new StringBuilder();
            for (byte b : hash) {
                String hex = Integer.toHexString(0xff & b);
                if (hex.length() == 1) hexString.append('0');
                hexString.append(hex);
            }
            return hexString.toString();
        } catch (NoSuchAlgorithmException e) {
            e.printStackTrace();
            return password;
        }
    }
}
