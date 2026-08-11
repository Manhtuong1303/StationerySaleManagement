package dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import javax.naming.Context;
import javax.naming.InitialContext;
import javax.naming.NamingException;
import javax.sql.DataSource;

public class DBContext {
    // Thông tin cấu hình cấu hình kết nối trực tiếp JDBC (Fallback)
    private static final String HOSTNAME = "LAPTOP-ML5846VI";
    private static final String PORT = "1433";
    private static final String DBNAME = "StationerySaleManagementDB";
    private static final String USERNAME = "productbd";
    private static final String PASSWORD = "12345";

    /**
     * Lấy kết nối đến Database. 
     * Ưu tiên dùng JNDI, thất bại sẽ chuyển sang JDBC thường.
     */
    public static Connection getConnection() throws SQLException, ClassNotFoundException {
        try {
            // 1. Thử kết nối bằng JNDI từ Application Server (Tomcat, WildFly, ...)
            return getJNDIConnection();
        } catch (NamingException e) {
            System.out.println("JNDI không khả dụng, đang chuyển sang kết nối trực tiếp bằng JDBC...");
            
            // 2. Fallback: Kết nối trực tiếp qua DriverManager nếu không chạy trên Server có JNDI
            Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
            String url = "jdbc:sqlserver://" + HOSTNAME + ":" + PORT 
                    + ";databaseName=" + DBNAME 
                    + ";encrypt=true;trustServerCertificate=true;";
            
            return DriverManager.getConnection(url, USERNAME, PASSWORD);
        }
    }

    /**
     * Phương thức phụ trách lấy DataSource cấu hình qua JNDI
     */
    private static Connection getJNDIConnection() throws NamingException, SQLException {
        Context initCtx = new InitialContext();
        Context envCtx = (Context) initCtx.lookup("java:comp/env");
        
        // Tìm kiếm DataSource đã được khai báo trong context.xml / server.xml
        DataSource ds = (DataSource) envCtx.lookup("jdbc/StationerySaleManagementDB");
        return ds.getConnection(); 
    }

    /**
     * Hàm main dùng để test kết nối trực tiếp (chạy ở môi trường Local máy ảo)
     */
    public static void main(String[] args) {
        try {
            System.out.println("Đang thử kết nối...");
            Connection conn = getConnection();
            if (conn != null) {
                System.out.println("Kết nối cơ sở dữ liệu THÀNH CÔNG!");
                conn.close(); // Nhớ đóng kết nối sau khi test
            }
        } catch (Exception e) {
            System.out.println("Kết nối THẤT BẠI. Chi tiết lỗi:");
            e.printStackTrace();
        }
    }
}