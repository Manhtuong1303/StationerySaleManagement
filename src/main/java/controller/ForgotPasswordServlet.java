package controller;

import dao.AccountDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.Random;

@WebServlet(name = "ForgotPasswordServlet", urlPatterns = {"/forgot-password"})
public class ForgotPasswordServlet extends HttpServlet {
    
    private AccountDAO accountDAO;
    
    @Override
    public void init() throws ServletException {
        super.init();
        accountDAO = new AccountDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("forgotPassword.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String email = request.getParameter("email");
        
        // Kiểm tra email tồn tại trong database
        if (email != null && !email.isEmpty()) {
            // Kiểm tra xem email có tồn tại không (thực hiện qua DAO)
            if (accountDAO.getAccountByEmail(email) != null) {
                // Tạo mã reset password ngẫu nhiên
                String resetCode = generateResetCode();
                
                // Lưu mã vào session (trong thực tế, lưu vào DB với time expiry)
                request.getSession().setAttribute("resetEmail", email);
                request.getSession().setAttribute("resetCode", resetCode);
                request.getSession().setAttribute("resetCodeTime", System.currentTimeMillis());
                
                // Đặt thông báo thành công
                request.setAttribute("success", "Mã xác nhận đã được gửi! Vui lòng kiểm tra email hoặc nhập mã: " + resetCode);
                request.setAttribute("email", email);
                request.getRequestDispatcher("forgotPassword.jsp").forward(request, response);
            } else {
                request.setAttribute("error", "Email không tồn tại trong hệ thống!");
                request.getRequestDispatcher("forgotPassword.jsp").forward(request, response);
            }
        }
    }
    
    private String generateResetCode() {
        Random random = new Random();
        int code = 100000 + random.nextInt(900000);
        return String.valueOf(code);
    }
}
