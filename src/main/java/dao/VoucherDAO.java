package dao;

import dto.Voucher;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Timestamp;

public class VoucherDAO {

    public Voucher getVoucherByCode(String code) {
        String sql = "SELECT * FROM Vouchers WHERE Code = ? AND IsActive = 1";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, code);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapVoucher(rs);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    private Voucher mapVoucher(ResultSet rs) throws Exception {
        Voucher v = new Voucher();
        v.setVoucherId(rs.getInt("VoucherID"));
        v.setCode(rs.getString("Code"));
        v.setDiscountType(rs.getString("DiscountType"));
        v.setDiscountValue(rs.getDouble("DiscountValue"));
        v.setMinOrderAmount(rs.getDouble("MinOrderAmount"));

        double maxDiscount = rs.getDouble("MaxDiscountAmount");
        v.setMaxDiscountAmount(rs.wasNull() ? null : maxDiscount);

        Timestamp expiry = rs.getTimestamp("ExpiryDate");
        v.setExpiryDate(expiry);

        v.setActive(rs.getBoolean("IsActive"));
        return v;
    }
}
