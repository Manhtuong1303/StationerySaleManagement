package controller;

import dao.CategoryDAO;
import dao.ProductDAO;
import dto.Category;
import dto.Product;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "ProductServlet", urlPatterns = {"/products", "/home"})
public class ProductServlet extends HttpServlet {

    private final ProductDAO productDAO = new ProductDAO();
    private final CategoryDAO categoryDAO = new CategoryDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String servletPath = request.getServletPath();

        // 1. Fetch categories
        List<Category> categories = categoryDAO.getAllCategories();
        request.setAttribute("categories", categories);

        // 2. Fetch parameters for filtering
        String query = request.getParameter("query");
        String categoryIdStr = request.getParameter("categoryId");
        String sort = request.getParameter("sort");

        Integer categoryId = null;
        if (categoryIdStr != null && !categoryIdStr.isEmpty()) {
            try {
                categoryId = Integer.parseInt(categoryIdStr);
            } catch (NumberFormatException e) {
                // Ignore
            }
        }

        // 3. Fetch products
        List<Product> products = productDAO.getProducts(query, categoryId, sort);
        request.setAttribute("products", products);
        request.setAttribute("query", query);
        request.setAttribute("selectedCategoryId", categoryId);
        request.setAttribute("selectedSort", sort);

        // 4. Route accordingly
        if ("/home".equalsIgnoreCase(servletPath) || "/index.jsp".equalsIgnoreCase(servletPath)) {
            // Put home specific lists (e.g. highlight products, stationery vs books)
            request.getRequestDispatcher("home.jsp").forward(request, response);
        } else {
            request.getRequestDispatcher("productList.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
