package controller;

import dao.CartDAO;
import dao.VoucherDAO;
import dto.Account;
import dto.Cart;
import dto.Voucher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

/**
 * Applies or removes a voucher code during checkout. The chosen voucher and
 * the discount it produces are kept in the session (not the request) so the
 * checkout page can re-display them across the redirect-after-POST, and so
 * CheckoutServlet can read the exact same values when the order is placed.
 */
@WebServlet(name = "VoucherServlet", urlPatterns = {"/apply-voucher"})
public class VoucherServlet extends HttpServlet {

    private final CartDAO cartDAO = new CartDAO();
    private final VoucherDAO voucherDAO = new VoucherDAO();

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
        if ("remove".equals(action)) {
            session.removeAttribute("appliedVoucher");
            session.removeAttribute("voucherDiscount");
            response.sendRedirect("checkout");
            return;
        }

        String code = request.getParameter("voucherCode");
        Cart cart = cartDAO.getCartByAccountId(account.getAccountId());

        if (code == null || code.trim().isEmpty()) {
            session.setAttribute("voucherError", true);
            session.setAttribute("voucherMessage", "Vui lòng nhập mã giảm giá.");
            response.sendRedirect("checkout");
            return;
        }

        code = code.trim().toUpperCase();
        double subtotal = (cart != null) ? cart.getTotalAmount() : 0;

        Voucher voucher = voucherDAO.getVoucherByCode(code);

        if (voucher == null) {
            session.setAttribute("voucherError", true);
            session.setAttribute("voucherMessage", "Mã giảm giá không tồn tại hoặc đã ngừng áp dụng.");
        } else if (voucher.isExpired()) {
            session.setAttribute("voucherError", true);
            session.setAttribute("voucherMessage", "Mã giảm giá \"" + code + "\" đã hết hạn sử dụng.");
        } else if (subtotal < voucher.getMinOrderAmount()) {
            session.setAttribute("voucherError", true);
            session.setAttribute("voucherMessage", "Đơn hàng cần tối thiểu " +
                    String.format("%,.0fđ", voucher.getMinOrderAmount()) + " để áp dụng mã \"" + code + "\".");
        } else {
            double discount = voucher.computeDiscount(subtotal);
            session.setAttribute("appliedVoucher", voucher);
            session.setAttribute("voucherDiscount", discount);
            session.setAttribute("voucherError", false);
            session.setAttribute("voucherMessage", "Áp dụng mã \"" + code + "\" thành công! Bạn được giảm " +
                    String.format("%,.0fđ", discount) + ".");
        }

        response.sendRedirect("checkout");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("checkout");
    }
}
