# PlyConnect Database Schema (Cloud Firestore)

PlyConnect uses **Cloud Firestore** as its primary real-time NoSQL database, paired with **Firebase Authentication** and `SharedPreferences` for local session persistence.

## Collections Overview

### 1. `products`
Stores all plywood, blockboard, HDHMR, and veneer products along with live warehouse stock levels.
- **Document ID**: `P001`, `P002`, ... or `P<timestamp>`
- **Fields**:
  - `id` (`string`): Product identifier
  - `name` (`string`): Product display name
  - `brand` (`string`): Brand name (e.g., `CENTURYPLY`, `GREENPLY`)
  - `category` (`string`): Category name (e.g., `Commercial`, `Marine`, `HDHMR`)
  - `thickness` (`string`): Sheet thickness (e.g., `18mm`, `19mm`)
  - `price` (`number`): Price per sq.ft in INR
  - `feature` (`string`): Key highlight (e.g., `Waterproof`, `Termite Proof`)
  - `image` (`string`): Asset path or image URI
  - `description` (`string`): Product description
  - `stock` (`number`): Available sheets in warehouse
  - `unit` (`string`): Stock unit (`Sheets`)
  - `threshold` (`number`): Low-stock alert threshold (default `10`)
  - `status` (`string`): `In Stock` | `Low Stock` | `Out of Stock`
  - `createdAt` (`timestamp`): Server creation timestamp
  - `updatedAt` (`timestamp`): Server update timestamp
- **Service**: `ProductService` (`lib/services/product_service.dart`)

### 2. `categories`
Stores plywood product categories.
- **Document ID**: `C001`, `C002`, ... or `C<timestamp>`
- **Fields**:
  - `id` (`string`)
  - `name` (`string`)
  - `description` (`string`)
  - `image` (`string`)
  - `createdAt` (`timestamp`)
  - `updatedAt` (`timestamp`)
- **Service**: `CategoryService` (`lib/services/category_service.dart`)

### 3. `brands`
Stores plywood manufacturers / brands.
- **Document ID**: `B001`, `B002`, ... or `B<timestamp>`
- **Fields**:
  - `id` (`string`)
  - `name` (`string`)
  - `description` (`string`)
  - `image` (`string`)
  - `createdAt` (`timestamp`)
  - `updatedAt` (`timestamp`)
- **Service**: `BrandService` (`lib/services/brand_service.dart`)

### 4. `users`
Stores registered customer profiles and delivery addresses.
- **Document ID**: `U001`, `U002`, ... or `U<timestamp>`
- **Fields**:
  - `id` (`string`)
  - `firebaseUid` (`string`, optional): Firebase Auth UID
  - `name` (`string`)
  - `email` (`string`)
  - `mobile` (`string`)
  - `password` (`string`): Demo fallback credential
  - `role` (`string`): `customer`
  - `address` (`string`): Saved delivery address
  - `joined` (`string`): Join date label
  - `createdAt` (`timestamp`)
  - `updatedAt` (`timestamp`)
- **Service**: `UserService` (`lib/services/user_service.dart`) & `AuthService` (`lib/services/auth_service.dart`)

### 5. `orders`
Stores customer orders and fulfillment status. Placing an order automatically deducts `quantity` from the matching `products` document.
- **Document ID**: `O001`, `O002`, ... or `O<timestamp>`
- **Fields**:
  - `id` (`string`)
  - `orderId` (`string`): Human-readable order number (e.g., `ORD-98765`)
  - `userId` (`string`): Customer ID
  - `customerName` (`string`)
  - `customerEmail` (`string`)
  - `customerPhone` (`string`)
  - `deliveryAddress` (`string`, optional)
  - `paymentMethod` (`string`, optional)
  - `date` (`string`): Display date
  - `status` (`string`): `Pending` | `Confirmed` | `Processing` | `Delivered`
  - `name` (`string`): Ordered product name
  - `brand` (`string`)
  - `thickness` (`string`)
  - `quantity` (`number`)
  - `total` (`number`): Order total in INR
  - `image` (`string`)
  - `createdAt` (`timestamp`)
  - `updatedAt` (`timestamp`)
- **Service**: `OrderService` (`lib/services/order_service.dart`)

### 6. `wishlist`
Stores saved products per customer.
- **Document ID**: `W001`, `W002`, ... or `<userId>_<productId>`
- **Fields**:
  - `id` (`string`)
  - `userId` (`string`): Owner customer ID
  - `productId` (`string`): Referenced product ID
  - `name` (`string`)
  - `brand` (`string`)
  - `category` (`string`)
  - `thickness` (`string`)
  - `price` (`number`)
  - `image` (`string`)
  - `createdAt` (`timestamp`)
- **Service**: `WishlistService` (`lib/services/wishlist_service.dart`)

### 7. `inquiries`
Stores customer/guest contact messages and bulk quote requests from Contact Shop.
- **Document ID**: `INQ<timestamp>`
- **Fields**:
  - `id` (`string`)
  - `name` (`string`)
  - `phone` (`string`)
  - `email` (`string`)
  - `message` (`string`)
  - `status` (`string`): `New` | `Replied` | `Closed`
  - `createdAt` (`timestamp`)
- **Service**: `InquiryService` (`lib/services/inquiry_service.dart`)

### 8. `settings`
Stores global shop configuration and admin profile documents:
- `settings/admin_profile`: `name`, `email`, `mobile`, `role`, `updatedAt`
- `settings/shop_info`: `shopName`, `phone`, `email`, `address`, `timings`, `updatedAt`
- **Services**: `UserService`, `InquiryService`
