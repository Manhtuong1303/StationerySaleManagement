package controller;

import dao.CartDAO;
import dao.OrderDAO;
import dto.Account;
import dto.Cart;
import dto.CartItem;
import dto.Order;
import dto.OrderDetail;
import dto.Voucher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet(name = "CheckoutServlet", urlPatterns = {"/checkout"})
public class CheckoutServlet extends HttpServlet {

    private final CartDAO cartDAO = new CartDAO();
    private final OrderDAO orderDAO = new OrderDAO();

    // Supported payment methods
    private static final String[] PAYMENT_METHODS = {"cod", "credit_card", "debit_card", "momo", "zalopay", "bank_transfer"};

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        Account account = (Account) session.getAttribute("account");

        if (account == null) {
            response.sendRedirect("login");
            return;
        }

        Cart cart = cartDAO.getCartByAccountId(account.getAccountId());
        if (cart == null || cart.getItems().isEmpty()) {
            request.setAttribute("error", "Giỏ hàng của bạn đang trống. Vui lòng thêm sản phẩm trước khi thanh toán.");
            request.getRequestDispatcher("cart.jsp").forward(request, response);
            return;
        }

        request.setAttribute("cart", cart);
        request.getRequestDispatcher("checkout.jsp").forward(request, response);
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

        Cart cart = cartDAO.getCartByAccountId(account.getAccountId());
        if (cart == null || cart.getItems().isEmpty()) {
            response.sendRedirect("cart");
            return;
        }

        // Get form parameters
        String fullName = request.getParameter("fullName");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");
        String notes = request.getParameter("notes");
        String paymentMethod = request.getParameter("paymentMethod");

        // Validation
        if (fullName == null || fullName.trim().isEmpty() ||
            phone == null || phone.trim().isEmpty() ||
            address == null || address.trim().isEmpty()) {
            
            request.setAttribute("error", "Vui lòng cung cấp đầy đủ họ tên, số điện thoại và địa chỉ giao hàng.");
            request.setAttribute("cart", cart);
            request.getRequestDispatcher("checkout.jsp").forward(request, response);
            return;
        }

        // Validate payment method
        if (!isValidPaymentMethod(paymentMethod)) {
            request.setAttribute("error", "Phương thức thanh toán không hợp lệ. Vui lòng chọn lại.");
            request.setAttribute("cart", cart);
            request.getRequestDispatcher("checkout.jsp").forward(request, response);
            return;
        }

        // Validate phone format
        if (!phone.matches("^[0-9]{10,11}$")) {
            request.setAttribute("error", "Số điện thoại không hợp lệ. Vui lòng nhập 10-11 chữ số.");
            request.setAttribute("cart", cart);
            request.getRequestDispatcher("checkout.jsp").forward(request, response);
            return;
        }

        // Validate stock before proceeding
        for (CartItem item : cart.getItems()) {
            if (item.getQuantity() > item.getProduct().getQuantity()) {
                request.setAttribute("error", "Sản phẩm \"" + item.getProduct().getProductName() + 
                                     "\" không đủ hàng trong kho (Hiện có: " + item.getProduct().getQuantity() + "). " +
                                     "Vui lòng cập nhật số lượng trong giỏ hàng.");
                request.setAttribute("cart", cart);
                request.getRequestDispatcher("checkout.jsp").forward(request, response);
                return;
            }
        }

        // Apply voucher (if any) — always recomputed server-side against the
        // current cart total, never trusted from the client, and clamped so
        // the discount can never exceed the subtotal.
        Voucher appliedVoucher = (Voucher) session.getAttribute("appliedVoucher");
        double discountAmount = 0;
        if (appliedVoucher != null) {
            discountAmount = appliedVoucher.computeDiscount(cart.getTotalAmount());
        }
        double finalAmount = cart.getTotalAmount() - discountAmount;
        if (finalAmount < 0) {
            finalAmount = 0;
        }

        // Process payment based on method
        boolean paymentProcessed = processPayment(paymentMethod, finalAmount, request, response);

        if (!paymentProcessed) {
            request.setAttribute("error", "Lỗi xử lý thanh toán. Vui lòng thử lại với phương thức khác.");
            request.setAttribute("cart", cart);
            request.getRequestDispatcher("checkout.jsp").forward(request, response);
            return;
        }

        // Create Order
        Order order = new Order();
        order.setAccountId(account.getAccountId());
        order.setTotalAmount(finalAmount);
        order.setVoucherCode(appliedVoucher != null ? appliedVoucher.getCode() : null);
        order.setDiscountAmount(discountAmount);
        order.setNotes((notes != null ? notes.trim() : "") + " [Thanh toán: " + getPaymentMethodName(paymentMethod) + "]");
        order.setStatus("Pending");
        
        List<OrderDetail> details = new ArrayList<>();
        for (CartItem item : cart.getItems()) {
            OrderDetail detail = new OrderDetail();
            detail.setProduct(item.getProduct());
            detail.setQuantity(item.getQuantity());
            detail.setPrice(item.getProduct().getPrice());
            details.add(detail);
        }
        order.setOrderDetails(details);

        boolean success = orderDAO.createOrder(order, cart.getCartId());

        if (success) {
            // Update session cart
            Cart emptyCart = cartDAO.getCartByAccountId(account.getAccountId());
            session.setAttribute("cart", emptyCart);

            // Voucher has been consumed by this order — clear it from the session
            session.removeAttribute("appliedVoucher");
            session.removeAttribute("voucherDiscount");
            session.removeAttribute("voucherMessage");
            session.removeAttribute("voucherError");

            // Redirect based on payment method
            if ("bank_transfer".equals(paymentMethod)) {
                session.setAttribute("successMessage", "Đặt hàng thành công! Vui lòng chuyển khoản theo thông tin dưới đây.");
                session.setAttribute("bankTransferInfo", getBankTransferInfo(order.getOrderId()));
                response.sendRedirect("orders");
            } else if ("cod".equals(paymentMethod)) {
                session.setAttribute("successMessage", "Đặt hàng thành công! Bạn sẽ thanh toán khi nhận hàng.");
                response.sendRedirect("orders");
            } else {
                session.setAttribute("successMessage", "Đặt hàng thành công! Đơn hàng của bạn đang được xử lý.");
                response.sendRedirect("orders");
            }
        } else {
            request.setAttribute("error", "Có lỗi xảy ra trong quá trình xử lý đơn hàng (có thể do hết hàng). Vui lòng kiểm tra lại.");
            request.setAttribute("cart", cart);
            request.getRequestDispatcher("checkout.jsp").forward(request, response);
        }
    }

    /**
     * Validate if payment method is supported
     */
    private boolean isValidPaymentMethod(String method) {
        if (method == null) return false;
        for (String supported : PAYMENT_METHODS) {
            if (supported.equals(method)) return true;
        }
        return false;
    }

    /**
     * Process payment based on selected method
     * In a real application, this would integrate with payment gateways
     */
    private boolean processPayment(String method, double amount, HttpServletRequest request, HttpServletResponse response) {
        switch (method) {
            case "cod":
                // COD: No processing needed, payment on delivery
                return true;
            case "credit_card":
            case "debit_card":
                // Would integrate with payment gateway (Stripe, Square, etc.)
                return true;
            case "momo":
                // Would integrate with Momo payment gateway
                return true;
            case "zalopay":
                // Would integrate with ZaloPay payment gateway
                return true;
            case "bank_transfer":
                // Bank transfer: Just mark as pending
                return true;
            default:
                return false;
        }
    }

    /**
     * Get human-readable payment method name
     */
    private String getPaymentMethodName(String method) {
        switch (method) {
            case "cod": return "Thanh toán khi nhận hàng";
            case "credit_card": return "Thẻ tín dụng";
            case "debit_card": return "Thẻ ghi nợ";
            case "momo": return "Ví Momo";
            case "zalopay": return "ZaloPay";
            case "bank_transfer": return "Chuyển khoản ngân hàng";
            default: return "Không xác định";
        }
    }

    /**
     * Get bank transfer information for orders
     */
    private String getBankTransferInfo(int orderId) {
        return "Chuyển khoản đến:\n" +
               "Ngân hàng: Vietcombank\n" +
               "Chủ tài khoản: Cửa hàng StationerySale\n" +
               "Số tài khoản: 0123456789\n" +
               "Nội dung: Thanh toán đơn hàng #" + orderId + "\n" +
               "Mã tham chiếu: ORD" + orderId;
    }
}

