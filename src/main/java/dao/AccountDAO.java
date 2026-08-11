package dao;

import dto.Account;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

public class AccountDAO {

    public Account login(String email, String password) {
    String sql = "SELECT * FROM Accounts WHERE Email = ? AND Password = ? AND Status = 'Active'";
    try (Connection conn = DBContext.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql)) {
         
        ps.setString(1, email);
        ps.setString(2, password);
        
        try (ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                Account acc = new Account();
                acc.setAccountId(rs.getInt("AccountID"));
                acc.setEmail(rs.getString("Email"));
                acc.setPassword(rs.getString("Password"));
                acc.setRole(rs.getString("Role"));
                acc.setStatus(rs.getString("Status"));
                return acc;
            }
        }
    } catch (Exception e) {
        e.printStackTrace(); // In lỗi ra Console của NetBeans để kiểm tra nếu lỗi kết nối
    }
    return null;
}

    public boolean register(String email, String passwordHash, String fullName, String phone, String address) {
        String insertAccountSql = "INSERT INTO Accounts (Email, Password, Role, Status) VALUES (?, ?, 'User', 'Active')";
        String insertUserSql = "INSERT INTO Users (AccountID, FullName, Phone, Address, Avatar) VALUES (?, ?, ?, ?, 'default-avatar.png')";
        String insertCartSql = "INSERT INTO Cart (AccountID) VALUES (?)";

        Connection conn = null;
        try {
            conn = DBContext.getConnection();
            conn.setAutoCommit(false); // start transaction

            int accountId = -1;
            // 1. Insert Account
            try (PreparedStatement ps = conn.prepareStatement(insertAccountSql, Statement.RETURN_GENERATED_KEYS)) {
                ps.setString(1, email);
                ps.setString(2, passwordHash);
                int rows = ps.executeUpdate();
                if (rows == 0) {
                    conn.rollback();
                    return false;
                }
                try (ResultSet rs = ps.getGeneratedKeys()) {
                    if (rs.next()) {
                        accountId = rs.getInt(1);
                    }
                }
            }

            if (accountId == -1) {
                conn.rollback();
                return false;
            }

            // 2. Insert User
            try (PreparedStatement ps = conn.prepareStatement(insertUserSql)) {
                ps.setInt(1, accountId);
                ps.setString(2, fullName);
                ps.setString(3, phone);
                ps.setString(4, address);
                ps.executeUpdate();
            }

            // 3. Create Cart
            try (PreparedStatement ps = conn.prepareStatement(insertCartSql)) {
                ps.setInt(1, accountId);
                ps.executeUpdate();
            }

            conn.commit(); // commit transaction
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

    public boolean isEmailExist(String email) {
        String sql = "SELECT AccountID FROM Accounts WHERE Email = ?";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, email);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return true;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public Account getAccountByEmail(String email) {
        String sql = "SELECT * FROM Accounts WHERE Email = ?";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, email);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Account acc = new Account();
                    acc.setAccountId(rs.getInt("AccountID"));
                    acc.setEmail(rs.getString("Email"));
                    acc.setPassword(rs.getString("Password"));
                    acc.setRole(rs.getString("Role"));
                    acc.setStatus(rs.getString("Status"));
                    return acc;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean updatePassword(String email, String newPasswordHash) {
        String sql = "UPDATE Accounts SET Password = ? WHERE Email = ?";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, newPasswordHash);
            ps.setString(2, email);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
}
