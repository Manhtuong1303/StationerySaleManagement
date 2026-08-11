package controller;

import dao.OrderDAO;
import dto.Account;
import dto.Order;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "OrderServlet", urlPatterns = {"/orders"})
public class OrderServlet extends HttpServlet {

    private final OrderDAO orderDAO = new OrderDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        Account account = (Account) session.getAttribute("account");

        if (account == null) {
            response.sendRedirect("login");
            return;
        }

        List<Order> orders = orderDAO.getOrdersByAccountId(account.getAccountId());
        request.setAttribute("orders", orders);

        request.getRequestDispatcher("orderHistory.jsp").forward(request, response);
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

        String orderIdStr = request.getParameter("orderId");
        String action = request.getParameter("action");

        if (orderIdStr != null && "cancel".equalsIgnoreCase(action)) {
            try {
                int orderId = Integer.parseInt(orderIdStr);
                Order order = orderDAO.getOrderById(orderId);
                
                // Security check: ensure order belongs to logged-in user and is Pending
                if (order != null && order.getAccountId() == account.getAccountId() && "Pending".equalsIgnoreCase(order.getStatus())) {
                    orderDAO.updateOrderStatus(orderId, "Cancelled");
                    session.setAttribute("successMessage", "Đã hủy đơn hàng thành công!");
                } else {
                    session.setAttribute("errorMessage", "Không thể hủy đơn hàng này.");
                }
            } catch (NumberFormatException e) {
                // Ignore
            }
        }
        response.sendRedirect("orders");
    }
}
