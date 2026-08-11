package dto;

import java.util.ArrayList;
import java.util.List;

public class Cart {
    private int cartId;
    private int accountId;
    private List<CartItem> items = new ArrayList<>();

    public Cart() {}

    public Cart(int cartId, int accountId) {
        this.cartId = cartId;
        this.accountId = accountId;
    }

    public int getCartId() {
        return cartId;
    }

    public void setCartId(int cartId) {
        this.cartId = cartId;
    }

    public int getAccountId() {
        return accountId;
    }

    public void setAccountId(int accountId) {
        this.accountId = accountId;
    }

    public List<CartItem> getItems() {
        return items;
    }

    public void setItems(List<CartItem> items) {
        this.items = items;
    }

    public int getTotalQuantity() {
        int total = 0;
        for (CartItem item : items) {
            total += item.getQuantity();
        }
        return total;
    }

    public double getTotalAmount() {
        double total = 0;
        for (CartItem item : items) {
            if (item.getProduct() != null) {
                total += item.getProduct().getPrice() * item.getQuantity();
            }
        }
        return total;
    }

    @Override
    public String toString() {
        return "Cart{" +
                "cartId=" + cartId +
                ", accountId=" + accountId +
                ", itemCount=" + items.size() +
                '}';
    }
}
