package dto;

import java.util.Date;

public class Voucher {
    private int voucherId;
    private String code;
    private String discountType; // "Percent" or "Fixed"
    private double discountValue;
    private double minOrderAmount;
    private Double maxDiscountAmount; // nullable — cap for Percent type
    private Date expiryDate; // nullable — never expires when null
    private boolean active;

    public Voucher() {}

    public int getVoucherId() {
        return voucherId;
    }

    public void setVoucherId(int voucherId) {
        this.voucherId = voucherId;
    }

    public String getCode() {
        return code;
    }

    public void setCode(String code) {
        this.code = code;
    }

    public String getDiscountType() {
        return discountType;
    }

    public void setDiscountType(String discountType) {
        this.discountType = discountType;
    }

    public double getDiscountValue() {
        return discountValue;
    }

    public void setDiscountValue(double discountValue) {
        this.discountValue = discountValue;
    }

    public double getMinOrderAmount() {
        return minOrderAmount;
    }

    public void setMinOrderAmount(double minOrderAmount) {
        this.minOrderAmount = minOrderAmount;
    }

    public Double getMaxDiscountAmount() {
        return maxDiscountAmount;
    }

    public void setMaxDiscountAmount(Double maxDiscountAmount) {
        this.maxDiscountAmount = maxDiscountAmount;
    }

    public Date getExpiryDate() {
        return expiryDate;
    }

    public void setExpiryDate(Date expiryDate) {
        this.expiryDate = expiryDate;
    }

    public boolean isActive() {
        return active;
    }

    public void setActive(boolean active) {
        this.active = active;
    }

    /**
     * Computes the discount amount for a given cart subtotal, applying the
     * percent/fixed rule and the max-discount cap. Never returns more than
     * the subtotal itself.
     */
    public double computeDiscount(double subtotal) {
        double discount;
        if ("Percent".equalsIgnoreCase(discountType)) {
            discount = subtotal * discountValue / 100.0;
            if (maxDiscountAmount != null && discount > maxDiscountAmount) {
                discount = maxDiscountAmount;
            }
        } else {
            discount = discountValue;
        }
        if (discount > subtotal) {
            discount = subtotal;
        }
        if (discount < 0) {
            discount = 0;
        }
        return discount;
    }

    public boolean isExpired() {
        return expiryDate != null && expiryDate.before(new Date());
    }
}
