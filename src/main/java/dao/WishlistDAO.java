package dao;

import dto.Product;
import dto.Wishlist;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class WishlistDAO {

    public List<Wishlist> getWishlistByAccountId(int accountId) {
        List<Wishlist> list = new ArrayList<>();
        String sql = "SELECT w.WishlistID, w.AccountID, w.ProductID, p.ProductName, p.Description, p.Price, p.Quantity AS Stock, p.ImageURL, p.CategoryID " +
                     "FROM Wishlist w " +
                     "JOIN Products p ON w.ProductID = p.ProductID " +
                     "WHERE w.AccountID = ? " +
                     "ORDER BY w.WishlistID DESC";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, accountId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Product product = new Product(
                        rs.getInt("ProductID"),
                        rs.getString("ProductName"),
                        rs.getString("Description"),
                        rs.getDouble("Price"),
                        rs.getInt("Stock"),
                        rs.getString("ImageURL"),
                        rs.getInt("CategoryID")
                    );
                    Wishlist item = new Wishlist(
                        rs.getInt("WishlistID"),
                        rs.getInt("AccountID"),
                        rs.getInt("ProductID"),
                        product
                    );
                    list.add(item);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public boolean addToWishlist(int accountId, int productId) {
        if (isProductInWishlist(accountId, productId)) {
            return true;
        }
        String sql = "INSERT INTO Wishlist (AccountID, ProductID) VALUES (?, ?)";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, accountId);
            ps.setInt(2, productId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean removeFromWishlist(int wishlistId) {
        String sql = "DELETE FROM Wishlist WHERE WishlistID = ?";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, wishlistId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean isProductInWishlist(int accountId, int productId) {
        String sql = "SELECT 1 FROM Wishlist WHERE AccountID = ? AND ProductID = ?";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, accountId);
            ps.setInt(2, productId);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public int getWishlistCount(int accountId) {
        String sql = "SELECT COUNT(*) FROM Wishlist WHERE AccountID = ?";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, accountId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }
}
