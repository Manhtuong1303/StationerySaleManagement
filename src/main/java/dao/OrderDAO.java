package dao;

import dto.Order;
import dto.OrderDetail;
import dto.Product;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class OrderDAO {

    public boolean createOrder(Order order, int cartId) {
        String insertOrderSql = "INSERT INTO Orders (AccountID, TotalAmount, Status, VoucherCode, DiscountAmount) VALUES (?, ?, 'Pending', ?, ?)";
        String insertDetailSql = "INSERT INTO OrderDetails (OrderID, ProductID, Quantity, Price) VALUES (?, ?, ?, ?)";
        String updateStockSql = "UPDATE Products SET Quantity = Quantity - ? WHERE ProductID = ? AND Quantity >= ?";
        String clearCartSql = "DELETE FROM CartItems WHERE CartID = ?";

        Connection conn = null;
        try {
            conn = DBContext.getConnection();
            conn.setAutoCommit(false); // Start transaction

            int orderId = -1;
            // 1. Insert Order
            try (PreparedStatement ps = conn.prepareStatement(insertOrderSql, Statement.RETURN_GENERATED_KEYS)) {
                ps.setInt(1, order.getAccountId());
                ps.setDouble(2, order.getTotalAmount());
                ps.setString(3, order.getVoucherCode());
                ps.setDouble(4, order.getDiscountAmount());
                ps.executeUpdate();
                try (ResultSet rs = ps.getGeneratedKeys()) {
                    if (rs.next()) {
                        orderId = rs.getInt(1);
                    }
                }
            }

            if (orderId == -1) {
                conn.rollback();
                return false;
            }

            // 2. Insert Details & Deduct Stock
            for (OrderDetail detail : order.getOrderDetails()) {
                // Insert details
                try (PreparedStatement ps = conn.prepareStatement(insertDetailSql)) {
                    ps.setInt(1, orderId);
                    ps.setInt(2, detail.getProduct().getProductId());
                    ps.setInt(3, detail.getQuantity());
                    ps.setDouble(4, detail.getPrice());
                    ps.executeUpdate();
                }

                // Deduct stock
                try (PreparedStatement ps = conn.prepareStatement(updateStockSql)) {
                    ps.setInt(1, detail.getQuantity());
                    ps.setInt(2, detail.getProduct().getProductId());
                    ps.setInt(3, detail.getQuantity());
                    int updated = ps.executeUpdate();
                    if (updated == 0) {
                        // Out of stock, rollback
                        conn.rollback();
                        return false;
                    }
                }
            }

            // 3. Clear Cart
            try (PreparedStatement ps = conn.prepareStatement(clearCartSql)) {
                ps.setInt(1, cartId);
                ps.executeUpdate();
            }

            conn.commit();
            return true;
        } catch (Exception e) {
            if (conn != null) {
                try {
                    conn.rollback();
                } catch (SQLException ex) {
                    ex.printStackTrace();
                }
            }
            e.printStackTrace();
        } finally {
            if (conn != null) {
                try {
                    conn.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        }
        return false;
    }

    public List<Order> getOrdersByAccountId(int accountId) {
        List<Order> orders = new ArrayList<>();
        String sql = "SELECT * FROM Orders WHERE AccountID = ? ORDER BY OrderDate DESC";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, accountId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Order order = new Order(
                        rs.getInt("OrderID"),
                        rs.getInt("AccountID"),
                        rs.getTimestamp("OrderDate"),
                        rs.getDouble("TotalAmount"),
                        rs.getString("Status")
                    );
                    order.setVoucherCode(rs.getString("VoucherCode"));
                    order.setDiscountAmount(rs.getDouble("DiscountAmount"));
                    order.setOrderDetails(getOrderDetails(order.getOrderId(), conn));
                    orders.add(order);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return orders;
    }

    public List<Order> getAllOrders() {
        List<Order> orders = new ArrayList<>();
        String sql = "SELECT o.*, u.FullName, u.Phone, u.Address " +
                     "FROM Orders o " +
                     "JOIN Users u ON o.AccountID = u.AccountID " +
                     "ORDER BY o.OrderDate DESC";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Order order = new Order(
                    rs.getInt("OrderID"),
                    rs.getInt("AccountID"),
                    rs.getTimestamp("OrderDate"),
                    rs.getDouble("TotalAmount"),
                    rs.getString("Status")
                );
                order.setFullName(rs.getString("FullName"));
                order.setPhone(rs.getString("Phone"));
                order.setAddress(rs.getString("Address"));
                order.setVoucherCode(rs.getString("VoucherCode"));
                order.setDiscountAmount(rs.getDouble("DiscountAmount"));
                order.setOrderDetails(getOrderDetails(order.getOrderId(), conn));
                orders.add(order);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return orders;
    }

    public Order getOrderById(int orderId) {
        String sql = "SELECT o.*, u.FullName, u.Phone, u.Address " +
                     "FROM Orders o " +
                     "JOIN Users u ON o.AccountID = u.AccountID " +
                     "WHERE o.OrderID = ?";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, orderId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Order order = new Order(
                        rs.getInt("OrderID"),
                        rs.getInt("AccountID"),
                        rs.getTimestamp("OrderDate"),
                        rs.getDouble("TotalAmount"),
                        rs.getString("Status")
                    );
                    order.setFullName(rs.getString("FullName"));
                    order.setPhone(rs.getString("Phone"));
                    order.setAddress(rs.getString("Address"));
                    order.setVoucherCode(rs.getString("VoucherCode"));
                    order.setDiscountAmount(rs.getDouble("DiscountAmount"));
                    order.setOrderDetails(getOrderDetails(orderId, conn));
                    return order;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean updateOrderStatus(int orderId, String newStatus) {
        String sql = "UPDATE Orders SET Status = ? WHERE OrderID = ?";
        Connection conn = null;
        try {
            conn = DBContext.getConnection();
            conn.setAutoCommit(false);

            // Fetch current status to check transitions
            String currentStatus = "";
            String selectStatusSql = "SELECT Status FROM Orders WHERE OrderID = ?";
            try (PreparedStatement ps = conn.prepareStatement(selectStatusSql)) {
                ps.setInt(1, orderId);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        currentStatus = rs.getString("Status");
                    }
                }
            }

            // Perform standard status update
            try (PreparedStatement ps = conn.prepareStatement(sql)) {
                ps.setString(1, newStatus);
                ps.setInt(2, orderId);
                ps.executeUpdate();
            }

            // If transitioning to Cancelled from a non-Cancelled state, return product stock
            if ("Cancelled".equalsIgnoreCase(newStatus) && !"Cancelled".equalsIgnoreCase(currentStatus)) {
                String selectDetailsSql = "SELECT ProductID, Quantity FROM OrderDetails WHERE OrderID = ?";
                String restoreStockSql = "UPDATE Products SET Quantity = Quantity + ? WHERE ProductID = ?";
                
                try (PreparedStatement ps = conn.prepareStatement(selectDetailsSql)) {
                    ps.setInt(1, orderId);
                    try (ResultSet rs = ps.executeQuery()) {
                        while (rs.next()) {
                            int productId = rs.getInt("ProductID");
                            int quantity = rs.getInt("Quantity");
                            try (PreparedStatement restorePs = conn.prepareStatement(restoreStockSql)) {
                                restorePs.setInt(1, quantity);
                                restorePs.setInt(2, productId);
                                restorePs.executeUpdate();
                            }
                        }
                    }
                }
            }

            conn.commit();
            return true;
        } catch (Exception e) {
            if (conn != null) {
                try {
                    conn.rollback();
                } catch (SQLException ex) {
                    ex.printStackTrace();
                }
            }
            e.printStackTrace();
        } finally {
            if (conn != null) {
                try {
                    conn.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        }
        return false;
    }

    private List<OrderDetail> getOrderDetails(int orderId, Connection conn) throws SQLException {
        List<OrderDetail> details = new ArrayList<>();
        String sql = "SELECT od.*, p.ProductName, p.ImageURL, p.CategoryID " +
                     "FROM OrderDetails od " +
                     "JOIN Products p ON od.ProductID = p.ProductID " +
                     "WHERE od.OrderID = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, orderId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Product p = new Product();
                    p.setProductId(rs.getInt("ProductID"));
                    p.setProductName(rs.getString("ProductName"));
                    p.setImageUrl(rs.getString("ImageURL"));
                    p.setCategoryId(rs.getInt("CategoryID"));

                    OrderDetail detail = new OrderDetail(
                        rs.getInt("OrderDetailID"),
                        rs.getInt("OrderID"),
                        p,
                        rs.getInt("Quantity"),
                        rs.getDouble("Price")
                    );
                    details.add(detail);
                }
            }
        }
        return details;
    }

    public int getTotalOrdersCount() {
        String sql = "SELECT COUNT(*) FROM Orders";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    public double getTotalRevenue() {
        String sql = "SELECT SUM(TotalAmount) FROM Orders WHERE Status = 'Completed'";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                return rs.getDouble(1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0.0;
    }
}
