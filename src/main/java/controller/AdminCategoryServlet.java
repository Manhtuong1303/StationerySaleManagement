package controller;

import dao.CategoryDAO;
import dto.Account;
import dto.Category;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "AdminCategoryServlet", urlPatterns = {"/admin-category"})
public class AdminCategoryServlet extends HttpServlet {

    private final CategoryDAO categoryDAO = new CategoryDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        Account account = (Account) session.getAttribute("account");

        if (account == null || !"Admin".equalsIgnoreCase(account.getRole())) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Bạn không có quyền truy cập trang này.");
            return;
        }

        List<Category> categories = categoryDAO.getAllCategories();
        request.setAttribute("categories", categories);
        request.getRequestDispatcher("adminCategory.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        Account account = (Account) session.getAttribute("account");

        if (account == null || !"Admin".equalsIgnoreCase(account.getRole())) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Bạn không có quyền truy cập trang này.");
            return;
        }

        String action = request.getParameter("action");
        String categoryName = request.getParameter("categoryName");

        try {
            if ("create".equalsIgnoreCase(action)) {
                if (categoryName != null && !categoryName.trim().isEmpty()) {
                    categoryDAO.insertCategory(categoryName.trim());
                    session.setAttribute("successMessage", "Thêm danh mục mới thành công!");
                } else {
                    session.setAttribute("errorMessage", "Tên danh mục không được để trống.");
                }
            } else if ("update".equalsIgnoreCase(action)) {
                String categoryIdStr = request.getParameter("categoryId");
                if (categoryIdStr != null && categoryName != null && !categoryName.trim().isEmpty()) {
                    int id = Integer.parseInt(categoryIdStr);
                    Category cat = new Category(id, categoryName.trim());
                    categoryDAO.updateCategory(cat);
                    session.setAttribute("successMessage", "Cập nhật danh mục thành công!");
                } else {
                    session.setAttribute("errorMessage", "Tên danh mục không được để trống.");
                }
            } else if ("delete".equalsIgnoreCase(action)) {
                String categoryIdStr = request.getParameter("categoryId");
                if (categoryIdStr != null) {
                    int id = Integer.parseInt(categoryIdStr);
                    categoryDAO.deleteCategory(id);
                    session.setAttribute("successMessage", "Xóa danh mục thành công!");
                }
            }
        } catch (Exception e) {
            session.setAttribute("errorMessage", "Có lỗi xảy ra: " + e.getMessage());
        }

        response.sendRedirect("admin-category");
    }
}
