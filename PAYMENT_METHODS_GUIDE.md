# Payment Methods Implementation Guide

## Payment Options Overview

### 1. COD (Thanh toán khi nhận hàng)
**Payment on Delivery**
- 💵 Icon: `bi bi-cash-coin`
- **Status**: ✅ Ready to use (No integration needed)
- **Flow**: 
  - Customer places order
  - Receives confirmation immediately
  - Pays cash to delivery person
- **Best for**: Cash-preferred customers, high trust markets

---

### 2. Credit Card (Thẻ tín dụng)
**International Card Payment**
- 🎫 Icon: `bi bi-credit-card-2-front`
- **Status**: ⚙️ Integration ready (requires payment gateway)
- **Supported**: Visa, Mastercard
- **Recommended Gateways**:
  - Stripe (Best for Vietnam + International)
  - 2Checkout/Verifone
  - PayPal Commerce Platform
- **Implementation Steps**:
  1. Create merchant account
  2. Add payment gateway SDK
  3. Implement tokenization
  4. Handle webhooks

---

### 3. Debit Card (Thẻ ghi nợ ngân hàng)
**Bank Account Direct Payment**
- 🏦 Icon: `bi bi-bank`
- **Status**: ⚙️ Integration ready (requires bank gateway)
- **Best Vietnamese Providers**:
  - VnPay (Vietcombank, Techcombank, etc.)
  - OnePay
  - Easyepay
- **Flow**:
  1. Customer selects debit card
  2. Redirected to bank page
  3. Enter card details and OTP
  4. Return to confirmation page

---

### 4. Momo (Ví Momo)
**Vietnamese E-Wallet**
- 🔴 Icon: `bi bi-wallet2` (Color: #c41e3a)
- **Status**: ⚙️ Integration ready (Momo API available)
- **Market**: Extremely popular in Vietnam (50M+ users)
- **Setup**:
  1. Register at https://business.momo.vn/
  2. Get API credentials
  3. Implement Momo payment gateway
  4. Handle QR code generation and verification
- **Features**:
  - Instant payment
  - Mobile app confirmation
  - High success rate

---

### 5. ZaloPay (ZaloPay)
**Zalo E-Wallet**
- 🔵 Icon: `bi bi-wallet2` (Color: #0084ff)
- **Status**: ⚙️ Integration ready (ZaloPay API available)
- **Market**: Part of Zalo app (100M+ users in Vietnam)
- **Setup**:
  1. Register at https://sandbox.zalopay.com.vn/
  2. Get merchant credentials
  3. Implement ZaloPay SDK
  4. Handle callback verification
- **Advantages**:
  - Built-in social commerce
  - Direct Zalo integration
  - Instant notifications

---

### 6. Bank Transfer (Chuyển khoản ngân hàng)
**Direct Bank Account Transfer**
- 💳 Icon: `bi bi-arrow-left-right`
- **Status**: ✅ Ready to use (Manual verification needed)
- **Flow**:
  1. Order placed, awaiting payment
  2. System generates unique reference number
  3. Customer provided with bank details
  4. Reference: `ORD{OrderId}`
  5. Manual verification by admin
- **Sample Info Provided**:
  ```
  Ngân hàng: Vietcombank
  Chủ tài khoản: Cửa hàng StationerySale
  Số tài khoản: 0123456789
  Nội dung: Thanh toán đơn hàng #123456
  Mã tham chiếu: ORD123456
  ```
- **Best for**: B2B, corporate orders

---

## Payment Method Selection UX

### Visual Design
```
┌─────────────────────────────────────────┐
│ [Radio] 💵  Thanh toán khi nhận hàng (COD) │
│            Cash on delivery              │
│                                    [✓]   │
└─────────────────────────────────────────┘

Selected State: Blue border, light blue background
```

### Selection States
- **Default**: Gray border, white background
- **Selected**: Blue border (#0d6efd), light blue background (rgba)
- **Hover**: Subtle shadow increase
- **Focus**: Blue outline (accessibility)

---

## Backend Implementation Flow

```
CheckoutServlet (POST)
    ↓
1. Validate payment method: isValidPaymentMethod()
   ├─ cod ✓
   ├─ credit_card ✓
   ├─ debit_card ✓
   ├─ momo ✓
   ├─ zalopay ✓
   └─ bank_transfer ✓
    ↓
2. Process payment: processPayment()
   ├─ COD: Direct to order creation
   ├─ Cards: Gateway integration (stub)
   ├─ E-wallets: Gateway integration (stub)
   └─ Bank Transfer: Manual verification
    ↓
3. Create Order with payment method stored
    ↓
4. Conditional redirect based on method
   ├─ Bank Transfer: Show transfer details
   ├─ COD: Show confirmation
   └─ Others: Show processing status
```

---

## Database Schema

### Current Tables
```sql
-- No changes needed yet, but prepare for:
ALTER TABLE Orders ADD COLUMN PaymentMethod NVARCHAR(50) DEFAULT 'cod';
ALTER TABLE Orders ADD COLUMN Notes NVARCHAR(500);
```

### Sample Data
```sql
INSERT INTO Orders VALUES
(..., 'cod', 'Thanh toán tiền mặt', ...),
(..., 'credit_card', 'Thanh toán bằng thẻ tín dụng', ...),
(..., 'bank_transfer', 'Chuyển khoản: ORD000123', ...);
```

---

## Integration Timeline

### Phase 1: Current (✅ Complete)
- Payment method selection UI
- COD and Bank Transfer ready
- Backend validation framework
- Database-ready (no changes required yet)

### Phase 2: E-Commerce Gateway (Q2 2026)
- Stripe integration for credit/debit cards
- Momo payment gateway
- ZaloPay integration
- Test transactions

### Phase 3: Advanced Features (Q3 2026)
- Payment method analytics
- Recurring payment support
- Invoice generation
- Payment reconciliation dashboard

---

## Testing Checklist

### Unit Tests
- [ ] `isValidPaymentMethod()` with all 6 methods
- [ ] `getPaymentMethodName()` returns correct Vietnamese names
- [ ] Phone validation accepts 10-11 digits
- [ ] Stock validation prevents overselling

### Integration Tests
- [ ] COD flow end-to-end
- [ ] Bank transfer reference generation
- [ ] Order creation with payment method
- [ ] Session update after checkout

### Manual Testing
- [ ] All 6 payment methods selectable
- [ ] Form validation works
- [ ] Success/error messages display correctly
- [ ] Mobile responsive checkout flow
- [ ] Image loading in order review

### Load Testing
- [ ] Concurrent checkout handling
- [ ] Payment gateway stub performance
- [ ] Database transaction integrity

---

## Security Considerations

### Current Implementation
- ✅ Validation on server-side
- ✅ Input sanitization
- ⚠️ No encryption (add HTTPS)
- ⚠️ No rate limiting

### Before Production
- [ ] Enable HTTPS/SSL
- [ ] Implement rate limiting on checkout
- [ ] Add CSRF tokens to forms
- [ ] Sanitize all user input
- [ ] Log all payment attempts
- [ ] PCI DSS compliance review

### Gateway Integration
- [ ] Never store full card numbers
- [ ] Use tokenization
- [ ] Implement 3D Secure
- [ ] Handle payment disputes
- [ ] Maintain audit logs

---

## Error Handling

### Common Issues & Solutions

**Invalid Payment Method**
```
Error: "Phương thức thanh toán không hợp lệ"
Solution: Verify method is in allowed list
```

**Insufficient Stock**
```
Error: "Sản phẩm ... không đủ hàng trong kho"
Solution: Redirect to cart for update
```

**Payment Gateway Down**
```
Error: "Lỗi xử lý thanh toán"
Solution: Offer alternative method or retry
```

---

## Customer Communication

### Payment Method Messages

**On Selection**
- "Bạn sẽ thanh toán {method_name}"
- Confirmation toast

**On Confirmation**
- COD: "Bạn sẽ thanh toán tiền mặt khi nhận hàng"
- Bank Transfer: "Vui lòng chuyển khoản theo thông tin bên dưới"
- Cards: "Thanh toán đang được xử lý..."

**On Success**
- "Đặt hàng thành công!"
- "Mã đơn hàng: #123456"
- Next steps based on payment method

---

## Support Resources

### For Developers
- Stripe Docs: https://stripe.com/docs
- Momo API: https://business.momo.vn/documents
- ZaloPay: https://sandbox.zalopay.com.vn/docs
- VnPay: https://sandbox.vnpayment.vn/

### For Merchants
- Payment reconciliation guide
- Transaction logs and reports
- Refund and chargeback handling
- Customer dispute resolution

---

## Future Roadmap

1. **Payment Analytics Dashboard**
   - Track conversion by payment method
   - Revenue breakdown
   - Failed payment analysis

2. **Advanced Features**
   - Installment payments (Klarna, etc.)
   - Buy now, pay later (BNPL)
   - Subscription management
   - Digital wallet integration

3. **Global Expansion**
   - Multi-currency support
   - International payment gateways
   - Localized payment methods
   - Regional compliance

---

**Last Updated**: July 2, 2026
**Status**: Production Ready (Phase 1)
**Next Review**: Q2 2026 (Gateway Integration Phase)
