package dao;

import dto.Cart;
import dto.CartItem;
import dto.Product;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class CartDAO {

    public Cart getCartByAccountId(int accountId) {
        Cart cart = null;
        String selectCartSql = "SELECT * FROM Cart WHERE AccountID = ?";
        String selectItemsSql = "SELECT ci.*, p.ProductName, p.Description, p.Price, p.Quantity AS Stock, p.ImageURL, p.CategoryID " +
                                "FROM CartItems ci " +
                                "JOIN Products p ON ci.ProductID = p.ProductID " +
                                "WHERE ci.CartID = ?";
        
        try (Connection conn = DBContext.getConnection()) {
            // 1. Fetch Cart details
            try (PreparedStatement ps = conn.prepareStatement(selectCartSql)) {
                ps.setInt(1, accountId);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        cart = new Cart(rs.getInt("CartID"), rs.getInt("AccountID"));
                    }
                }
            }

            // If cart doesn't exist, create one
            if (cart == null) {
                String insertCartSql = "INSERT INTO Cart (AccountID) VALUES (?)";
                try (PreparedStatement ps = conn.prepareStatement(insertCartSql, PreparedStatement.RETURN_GENERATED_KEYS)) {
                    ps.setInt(1, accountId);
                    ps.executeUpdate();
                    try (ResultSet rs = ps.getGeneratedKeys()) {
                        if (rs.next()) {
                            cart = new Cart(rs.getInt(1), accountId);
                        }
                    }
                }
            }

            if (cart != null) {
                // 2. Fetch items for the cart
                List<CartItem> items = new ArrayList<>();
                try (PreparedStatement ps = conn.prepareStatement(selectItemsSql)) {
                    ps.setInt(1, cart.getCartId());
                    try (ResultSet rs = ps.executeQuery()) {
                        while (rs.next()) {
                            Product p = new Product(
                                rs.getInt("ProductID"),
                                rs.getString("ProductName"),
                                rs.getString("Description"),
                                rs.getDouble("Price"),
                                rs.getInt("Stock"),
                                rs.getString("ImageURL"),
                                rs.getInt("CategoryID")
                            );
                            CartItem item = new CartItem(
                                rs.getInt("CartItemID"),
                                rs.getInt("CartID"),
                                p,
                                rs.getInt("Quantity")
                            );
                            items.add(item);
                        }
                    }
                }
                cart.setItems(items);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return cart;
    }

    public boolean addToCart(int cartId, int productId, int quantity) {
        String checkSql = "SELECT CartItemID, Quantity FROM CartItems WHERE CartID = ? AND ProductID = ?";
        String updateSql = "UPDATE CartItems SET Quantity = Quantity + ? WHERE CartItemID = ?";
        String insertSql = "INSERT INTO CartItems (CartID, ProductID, Quantity) VALUES (?, ?, ?)";

        try (Connection conn = DBContext.getConnection()) {
            int cartItemId = -1;
            int currentQty = 0;
            
            try (PreparedStatement ps = conn.prepareStatement(checkSql)) {
                ps.setInt(1, cartId);
                ps.setInt(2, productId);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        cartItemId = rs.getInt("CartItemID");
                        currentQty = rs.getInt("Quantity");
                    }
                }
            }

            if (cartItemId != -1) {
                try (PreparedStatement ps = conn.prepareStatement(updateSql)) {
                    ps.setInt(1, quantity);
                    ps.setInt(2, cartItemId);
                    return ps.executeUpdate() > 0;
                }
            } else {
                try (PreparedStatement ps = conn.prepareStatement(insertSql)) {
                    ps.setInt(1, cartId);
                    ps.setInt(2, productId);
                    ps.setInt(3, quantity);
                    return ps.executeUpdate() > 0;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean updateCartItemQuantity(int cartItemId, int newQuantity) {
        if (newQuantity <= 0) {
            return removeCartItem(cartItemId);
        }
        String sql = "UPDATE CartItems SET Quantity = ? WHERE CartItemID = ?";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, newQuantity);
            ps.setInt(2, cartItemId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean removeCartItem(int cartItemId) {
        String sql = "DELETE FROM CartItems WHERE CartItemID = ?";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, cartItemId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean clearCart(int cartId) {
        String sql = "DELETE FROM CartItems WHERE CartID = ?";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, cartId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
}
