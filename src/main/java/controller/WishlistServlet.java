package controller;

import dao.WishlistDAO;
import dto.Account;
import dto.Wishlist;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "WishlistServlet", urlPatterns = {"/wishlist"})
public class WishlistServlet extends HttpServlet {

    private final WishlistDAO wishlistDAO = new WishlistDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        Account account = (Account) session.getAttribute("account");

        if (account == null) {
            response.sendRedirect("login");
            return;
        }

        List<Wishlist> items = wishlistDAO.getWishlistByAccountId(account.getAccountId());
        session.setAttribute("wishlistCount", wishlistDAO.getWishlistCount(account.getAccountId()));
        request.setAttribute("wishlistItems", items);
        request.getRequestDispatcher("wishlist.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        Account account = (Account) session.getAttribute("account");

        if (account == null) {
            response.sendRedirect("login");
            return;
        }

        String action = request.getParameter("action");
        String productIdStr = request.getParameter("productId");
        String wishlistIdStr = request.getParameter("wishlistId");

        try {
            if ("add".equalsIgnoreCase(action) && productIdStr != null) {
                int productId = Integer.parseInt(productIdStr);
                boolean added = wishlistDAO.addToWishlist(account.getAccountId(), productId);
                if (added) {
                    session.setAttribute("successMessage", "Sản phẩm đã được thêm vào yêu thích.");
                } else {
                    session.setAttribute("errorMessage", "Không thể thêm sản phẩm vào yêu thích.");
                }
            } else if ("remove".equalsIgnoreCase(action) && wishlistIdStr != null) {
                int wishlistId = Integer.parseInt(wishlistIdStr);
                boolean removed = wishlistDAO.removeFromWishlist(wishlistId);
                if (removed) {
                    session.setAttribute("successMessage", "Đã xóa sản phẩm khỏi danh sách yêu thích.");
                } else {
                    session.setAttribute("errorMessage", "Không thể xóa sản phẩm khỏi danh sách yêu thích.");
                }
            }
        } catch (NumberFormatException e) {
            session.setAttribute("errorMessage", "Dữ liệu không hợp lệ.");
        }

        session.setAttribute("wishlistCount", wishlistDAO.getWishlistCount(account.getAccountId()));
        response.sendRedirect("wishlist");
    }
}
