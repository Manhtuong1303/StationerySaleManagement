package controller;

import dao.AccountDAO;
import dao.UserDAO;
import dao.WishlistDAO;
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

@WebServlet(name = "LoginServlet", urlPatterns = {"/login"})
public class LoginServlet extends HttpServlet {

    private final AccountDAO accountDAO = new AccountDAO();
    private final UserDAO userDAO = new UserDAO();
    private final WishlistDAO wishlistDAO = new WishlistDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        if (session.getAttribute("account") != null) {
            Account account = (Account) session.getAttribute("account");
            if (account.getRole() != null && "Admin".equalsIgnoreCase(account.getRole().trim())) {
                response.sendRedirect("admin-dashboard");
            } else {
                response.sendRedirect("home");
            }
            return;
        }
        // Preserve optional "next" parameter so we can redirect after login
        String next = request.getParameter("next");
        if (next != null && !next.trim().isEmpty()) {
            request.setAttribute("next", next);
        }
        request.getRequestDispatcher("login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // 1. Lấy dữ liệu và xóa bỏ khoảng trắng thừa ở 2 đầu đầu vào (Tránh lỗi gõ nhầm dấu cách)
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if (email != null) email = email.trim();
        if (password != null) password = password.trim();

        // 2. Kiểm tra dữ liệu rỗng
        if (email == null || email.isEmpty() || password == null || password.isEmpty()) {
            request.setAttribute("error", "Vui lòng điền đầy đủ email và mật khẩu.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }

        // 3. Tiến hành mã hóa mật khẩu và gọi Database kiểm tra
        String passwordHash = Validation.hashPassword(password);
        
        // Dòng Debug: Giúp bạn nhìn thấy chuỗi băm thực tế tại Console NetBeans để đối chiếu SQL
        System.out.println("[Login Debug] Email: " + email + " | Hash: " + passwordHash);

        Account account = accountDAO.login(email, passwordHash);

        // 4. Xử lý logic chuyển hướng dựa trên dữ liệu Account trả về
        if (account != null && account.getStatus() != null && "Active".equalsIgnoreCase(account.getStatus().trim())) {
            HttpSession session = request.getSession();
            session.setAttribute("account", account);
            
            // Lấy thông tin chi tiết người dùng
            User user = userDAO.getUserByAccountId(account.getAccountId());
            session.setAttribute("user", user);
            
            // Đếm số sản phẩm yêu thích
            int count = wishlistDAO.getWishlistCount(account.getAccountId());
            session.setAttribute("wishlistCount", count);

            // Kiểm tra quyền (Sử dụng thêm .trim() để triệt tiêu lỗi khoảng trắng từ DB nếu có)
            String role = (account.getRole() != null) ? account.getRole().trim() : "";
            // If a 'next' parameter was provided (and looks like a relative path), redirect there
            String next = request.getParameter("next");
            if (next != null && !next.trim().isEmpty() && !next.toLowerCase().startsWith("http")) {
                // Normalize: prevent protocol-relative or absolute external redirects
                if (next.startsWith("/")) {
                    response.sendRedirect(request.getContextPath() + next);
                } else {
                    response.sendRedirect(next);
                }
                return;
            }

            if ("Admin".equalsIgnoreCase(role)) {
                response.sendRedirect("admin-dashboard");
            } else {
                response.sendRedirect("home");
            }
        } else {
            // Trường hợp sai thông tin hoặc tài khoản đang bị Blocked
            request.setAttribute("error", "Email hoặc mật khẩu không chính xác hoặc tài khoản đã bị khóa.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}