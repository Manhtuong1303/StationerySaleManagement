package controller;

import dao.AdminReportDAO;
import dto.Account;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;
import java.util.Map;

@WebServlet(name = "AdminReportServlet", urlPatterns = {"/admin-report"})
public class AdminReportServlet extends HttpServlet {

    private final AdminReportDAO reportDAO = new AdminReportDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        Account account = (Account) session.getAttribute("account");

        if (account == null || !"Admin".equalsIgnoreCase(account.getRole())) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Bạn không có quyền truy cập trang này.");
            return;
        }

        int totalOrders = reportDAO.getTotalOrdersCount();
        double totalRevenue = reportDAO.getTotalRevenue();
        Map<String, Double> monthly = reportDAO.getMonthlyRevenue(12);
        Map<String, Integer> byStatus = reportDAO.getOrdersCountByStatus();
        java.util.List topProducts = reportDAO.getTopProducts(10);

        request.setAttribute("totalOrders", totalOrders);
        request.setAttribute("totalRevenue", totalRevenue);
        request.setAttribute("monthlyRevenue", monthly);
        request.setAttribute("ordersByStatus", byStatus);
        request.setAttribute("topProducts", topProducts);

        request.getRequestDispatcher("adminReport.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
