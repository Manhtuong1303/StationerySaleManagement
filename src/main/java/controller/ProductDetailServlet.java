package controller;

import dao.ProductDAO;
import dao.ReviewDAO;
import dto.Account;
import dto.Product;
import dto.Review;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "ProductDetailServlet", urlPatterns = {"/product-detail"})
public class ProductDetailServlet extends HttpServlet {

    private final ProductDAO productDAO = new ProductDAO();
    private final ReviewDAO reviewDAO = new ReviewDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String idStr = request.getParameter("id");
        if (idStr == null || idStr.isEmpty()) {
            response.sendRedirect("products");
            return;
        }

        try {
            int productId = Integer.parseInt(idStr);
            Product product = productDAO.getProductById(productId);

            if (product == null) {
                response.sendRedirect("products");
                return;
            }

            List<Review> reviews = reviewDAO.getReviewsByProductId(productId);
            double avgRating = reviewDAO.getAverageRating(productId);

            request.setAttribute("product", product);
            request.setAttribute("reviews", reviews);
            request.setAttribute("avgRating", avgRating);

            request.getRequestDispatcher("productDetail.jsp").forward(request, response);
        } catch (NumberFormatException e) {
            response.sendRedirect("products");
        }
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

        String productIdStr = request.getParameter("productId");
        String ratingStr = request.getParameter("rating");
        String comment = request.getParameter("comment");

        if (productIdStr == null || ratingStr == null) {
            response.sendRedirect("products");
            return;
        }

        try {
            int productId = Integer.parseInt(productIdStr);
            int rating = Integer.parseInt(ratingStr);

            Review review = new Review();
            review.setAccountId(account.getAccountId());
            review.setProductId(productId);
            review.setRating(rating);
            review.setComment(comment);

            reviewDAO.insertReview(review);

            response.sendRedirect("product-detail?id=" + productId);
        } catch (NumberFormatException e) {
            response.sendRedirect("products");
        }
    }
}
