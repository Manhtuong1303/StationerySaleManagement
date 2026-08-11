package controller;

import dao.CategoryDAO;
import dao.ProductDAO;
import dto.Account;
import dto.Category;
import dto.Product;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;
import java.io.File;
import java.io.IOException;
import java.util.List;
import java.util.UUID;

@WebServlet(name = "AdminProductServlet", urlPatterns = {"/admin-product"})
@MultipartConfig(
    maxFileSize = 5242880,  // 5MB
    maxRequestSize = 10485760  // 10MB
)
public class AdminProductServlet extends HttpServlet {

    private final ProductDAO productDAO = new ProductDAO();
    private final CategoryDAO categoryDAO = new CategoryDAO();
    private static final String UPLOAD_DIR = "images/products";


    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        Account account = (Account) session.getAttribute("account");

        if (account == null || !"Admin".equalsIgnoreCase(account.getRole())) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Bạn không có quyền truy cập trang này.");
            return;
        }

        // Fetch products and categories
        List<Product> products = productDAO.getAllProducts();
        List<Category> categories = categoryDAO.getAllCategories();

        request.setAttribute("products", products);
        request.setAttribute("categories", categories);

        request.getRequestDispatcher("adminProduct.jsp").forward(request, response);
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

        try {
            if ("create".equalsIgnoreCase(action) || "update".equalsIgnoreCase(action)) {
                String productName = request.getParameter("productName");
                String description = request.getParameter("description");
                String priceStr = request.getParameter("price");
                String quantityStr = request.getParameter("quantity");
                String categoryIdStr = request.getParameter("categoryId");
                
                // Handle file upload; preserve existing image when updating without a new file
                String existingImageUrl = request.getParameter("existingImageUrl");
                String imageUrl = "default-product.jpg";
                if (existingImageUrl != null && !existingImageUrl.trim().isEmpty()) {
                    imageUrl = existingImageUrl.trim();
                }

                String contentType = request.getContentType();
                if (contentType != null && contentType.toLowerCase().startsWith("multipart/")) {
                    Part imagePart = request.getPart("productImage");
                    if (imagePart != null && imagePart.getSize() > 0) {
                        String uploadedImageUrl = handleImageUpload(imagePart, request);
                        if (uploadedImageUrl == null) {
                            session.setAttribute("errorMessage", "Lỗi tải file ảnh. Vui lòng thử lại!");
                            response.sendRedirect("admin-product");
                            return;
                        }
                        imageUrl = uploadedImageUrl;
                    }
                }

                if (productName == null || productName.trim().isEmpty() ||
                    priceStr == null || priceStr.trim().isEmpty() ||
                    quantityStr == null || quantityStr.trim().isEmpty() ||
                    categoryIdStr == null || categoryIdStr.trim().isEmpty()) {
                    session.setAttribute("errorMessage", "Vui lòng nhập đầy đủ thông tin sản phẩm.");
                    response.sendRedirect("admin-product");
                    return;
                }

                double price = Double.parseDouble(priceStr);
                int quantity = Integer.parseInt(quantityStr);
                int categoryId = Integer.parseInt(categoryIdStr);

                Product p = new Product();
                p.setProductName(productName.trim());
                p.setDescription(description != null ? description.trim() : "");
                p.setPrice(price);
                p.setQuantity(quantity);
                p.setImageUrl(imageUrl);
                p.setCategoryId(categoryId);

                if ("create".equalsIgnoreCase(action)) {
                    productDAO.insertProduct(p);
                    session.setAttribute("successMessage", "Thêm sản phẩm mới thành công!");
                } else {
                    int productId = Integer.parseInt(request.getParameter("productId"));
                    p.setProductId(productId);
                    productDAO.updateProduct(p);
                    session.setAttribute("successMessage", "Cập nhật sản phẩm thành công!");
                }
            } else if ("delete".equalsIgnoreCase(action)) {
                String productIdStr = request.getParameter("productId");
                if (productIdStr != null) {
                    int id = Integer.parseInt(productIdStr);
                    productDAO.deleteProduct(id);
                    session.setAttribute("successMessage", "Xóa sản phẩm thành công!");
                }
            }
        } catch (Exception e) {
            session.setAttribute("errorMessage", "Có lỗi xảy ra: " + e.getMessage());
        }

        response.sendRedirect("admin-product");
    }
    
    private String handleImageUpload(Part filePart, HttpServletRequest request) {
        try {
            String fileName = extractFileName(filePart);
            if (fileName == null || fileName.isEmpty()) {
                return null;
            }
            
            // Validate file extension
            String fileExtension = fileName.substring(fileName.lastIndexOf(".")).toLowerCase();
            String[] allowedExtensions = {".jpg", ".jpeg", ".png", ".gif", ".webp"};
            boolean isAllowed = false;
            for (String ext : allowedExtensions) {
                if (fileExtension.equals(ext)) {
                    isAllowed = true;
                    break;
                }
            }
            
            if (!isAllowed) {
                return null;
            }
            
            // Generate unique filename
            String uniqueFileName = UUID.randomUUID().toString() + fileExtension;
            
            // Get upload directory
            String uploadPath = request.getServletContext().getRealPath("") + File.separator + UPLOAD_DIR;
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) {
                uploadDir.mkdirs();
            }
            
            // Save file
            String filePath = uploadPath + File.separator + uniqueFileName;
            filePart.write(filePath);
            
            // Return relative path for database
            return UPLOAD_DIR.replace("\\", "/") + "/" + uniqueFileName;
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
    
    private String extractFileName(Part part) {
        String contentDisp = part.getHeader("content-disposition");
        String[] items = contentDisp.split(";");
        for (String s : items) {
            if (s.trim().startsWith("filename")) {
                return new File(s.substring(s.indexOf("=") + 2, s.length() - 1)).getName();
            }
        }
        return null;
    }
}
