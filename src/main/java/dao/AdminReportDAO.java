package dao;

import dto.Product;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

public class AdminReportDAO {

    public int getTotalOrdersCount() {
        String sql = "SELECT COUNT(*) FROM Orders";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getInt(1);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    public double getTotalRevenue() {
        String sql = "SELECT ISNULL(SUM(TotalAmount),0) FROM Orders WHERE Status = 'Completed'";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getDouble(1);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0.0;
    }

    // Monthly revenue for last N months (key = yyyy-MM)
    public Map<String, Double> getMonthlyRevenue(int monthsBack) {
        Map<String, Double> map = new LinkedHashMap<>();
        String sql = "SELECT FORMAT(OrderDate, 'yyyy-MM') AS YM, ISNULL(SUM(TotalAmount),0) AS Revenue " +
                     "FROM Orders " +
                     "WHERE OrderDate >= DATEADD(MONTH, -? , GETDATE()) " +
                     "GROUP BY FORMAT(OrderDate, 'yyyy-MM') " +
                     "ORDER BY YM";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, monthsBack);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    map.put(rs.getString("YM"), rs.getDouble("Revenue"));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return map;
    }

    // Top N products by total quantity sold
    public List<Product> getTopProducts(int limit) {
        List<Product> list = new ArrayList<>();
        // SQL Server does not allow parameter for TOP clause in all configurations, build query string safely
        String sql = "SELECT TOP " + limit + " p.ProductID, p.ProductName, p.ImageURL, SUM(od.Quantity) AS Sold " +
                     "FROM OrderDetails od JOIN Products p ON od.ProductID = p.ProductID " +
                     "GROUP BY p.ProductID, p.ProductName, p.ImageURL " +
                     "ORDER BY Sold DESC";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Product p = new Product();
                p.setProductId(rs.getInt("ProductID"));
                p.setProductName(rs.getString("ProductName"));
                p.setImageUrl(rs.getString("ImageURL"));
                list.add(p);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // Orders count by status
    public Map<String, Integer> getOrdersCountByStatus() {
        Map<String, Integer> map = new LinkedHashMap<>();
        String sql = "SELECT Status, COUNT(*) AS C FROM Orders GROUP BY Status";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                map.put(rs.getString("Status"), rs.getInt("C"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return map;
    }
}
