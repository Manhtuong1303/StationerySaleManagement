package dto;

public class Wishlist {
    private int wishlistId;
    private int accountId;
    private int productId;
    private Product product; // Helper

    public Wishlist() {}

    public Wishlist(int wishlistId, int accountId, int productId) {
        this.wishlistId = wishlistId;
        this.accountId = accountId;
        this.productId = productId;
    }

    public Wishlist(int wishlistId, int accountId, int productId, Product product) {
        this.wishlistId = wishlistId;
        this.accountId = accountId;
        this.productId = productId;
        this.product = product;
    }

    public int getWishlistId() {
        return wishlistId;
    }

    public void setWishlistId(int wishlistId) {
        this.wishlistId = wishlistId;
    }

    public int getAccountId() {
        return accountId;
    }

    public void setAccountId(int accountId) {
        this.accountId = accountId;
    }

    public int getProductId() {
        return productId;
    }

    public void setProductId(int productId) {
        this.productId = productId;
    }

    public Product getProduct() {
        return product;
    }

    public void setProduct(Product product) {
        this.product = product;
    }

    @Override
    public String toString() {
        return "Wishlist{" +
                "wishlistId=" + wishlistId +
                ", accountId=" + accountId +
                ", productId=" + productId +
                '}';
    }
}
