package controller;

import dao.CartDAO;
import dto.Account;
import dto.Cart;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet(name = "RemoveCartServlet", urlPatterns = {"/remove-cart"})
public class RemoveCartServlet extends HttpServlet {

    private final CartDAO cartDAO = new CartDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        Account account = (Account) session.getAttribute("account");

        if (account == null) {
            response.sendRedirect("login");
            return;
        }

        String cartItemIdStr = request.getParameter("cartItemId");
        String action = request.getParameter("action"); // 'remove' or 'update'
        String quantityStr = request.getParameter("quantity");

        if (cartItemIdStr == null) {
            response.sendRedirect("cart");
            return;
        }

        try {
            int cartItemId = Integer.parseInt(cartItemIdStr);

            if ("update".equalsIgnoreCase(action) && quantityStr != null) {
                int quantity = Integer.parseInt(quantityStr);
                cartDAO.updateCartItemQuantity(cartItemId, quantity);
            } else {
                cartDAO.removeCartItem(cartItemId);
            }

            // Fetch the updated cart and update the session
            Cart updatedCart = cartDAO.getCartByAccountId(account.getAccountId());
            session.setAttribute("cart", updatedCart);

            response.sendRedirect("cart");
        } catch (NumberFormatException e) {
            response.sendRedirect("cart");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }
}
