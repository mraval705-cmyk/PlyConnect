# PlyConnect — User & Guest Section Widget List

Yeh document **PlyConnect** application ke **User aur Guest sections** ke screens aur unke **main 3-4 widgets** ki simplified list hai. 

College viva aur practical exam ke liye banaya gaya hai taaki examiner ko easily explain kiya ja sake bina kisi complex ya over-engineered explanation ke.

---

## 1. Quick Master Table: Konse Screen Me Konsa Main Widget Hai

> **Note for Viva**: Examiner ko harr page ke sabhi chhote-mote widgets (jaise SizedBox, Padding) batane ki zaroorat nahi hoti. Sirf yeh **3 ya 4 main widgets** bolne par viva complete aur natural lagta hai.

| # | Screen Name | File Path | Main 3-4 Widgets | Viva Summary (1 Line) |
|:---:|---|---|---|---|
| **1** | **Splash Screen** | `lib/splash.dart` | `Scaffold`, `Image.asset`, `Text` | App start hone par 3 second logo aur title dikhata hai. |
| **2** | **Welcome Screen** | `lib/guest/welcome.dart` | `Scaffold`, `Image.asset`, `ElevatedButton`, `OutlinedButton` | "Login" ya "Explore as Guest" choose karne ki screen. |
| **3** | **User Login Screen** | `lib/login.dart` | `Scaffold`, `Form`, `TextFormField`, `ElevatedButton` | Customer login form (Username/Mobile aur Password). |
| **4** | **User Signup Screen** | `lib/signup.dart` | `Scaffold`, `Form`, `TextFormField`, `ElevatedButton` | New customer registration form with basic validation. |
| **5** | **Guest Home Screen** | `lib/guest/home.dart` | `Scaffold`, `AppBar`, `ListView`, `TextField` | Main store catalog jisme search bar aur category chips hain. |
| **6** | **Product Details** | `lib/guest/product_details.dart` | `Scaffold`, `AppBar`, `Image.asset`, `ElevatedButton` | Plywood sheet ki specifications, thickness aur enquire button. |
| **7** | **Browse Products** | `lib/guest/browse_products.dart` | `Scaffold`, `AppBar`, `ListView`, `TextField` | Saare plywood sheets ki list with live search filter. |
| **8** | **Categories Screen** | `lib/guest/categories_page.dart` | `Scaffold`, `AppBar`, `ListView`, `Card` | Plywood grades (Commercial, Marine, BWP, Veneers) ki list. |
| **9** | **Brand Products** | `lib/guest/brand_products.dart` | `Scaffold`, `AppBar`, `ListView`, `Image.asset` | Particular brand (CenturyPly, Greenply) ke products ki list. |
| **10** | **Compare Products** | `lib/guest/compare_products.dart` | `Scaffold`, `AppBar`, `Row`, `ElevatedButton` | 2 plywood sheets ko side-by-side compare karne ki screen. |
| **11** | **Select to Compare** | `lib/guest/select_product.dart` | `Scaffold`, `AppBar`, `ListView`, `ListTile` | Comparison ke liye dusra product select karne ki list. |
| **12** | **Contact Shop / Enquiry** | `lib/guest/contact_shop.dart` | `Scaffold`, `AppBar`, `Form`, `ElevatedButton` | Price quote mangne aur shopkeeper ko message bhejne ka form. |
| **13** | **My Profile Screen** | `lib/user/my_profile.dart` | `Scaffold`, `AppBar`, `ListTile`, `OutlinedButton` | Customer profile details aur account options (Orders, Address). |
| **14** | **Edit Profile Screen** | `lib/user/edit_profile.dart` | `Scaffold`, `AppBar`, `Form`, `ElevatedButton` | Name, email aur phone number update karne ka form. |
| **15** | **Edit Delivery Address** | `lib/user/edit_address.dart` | `Scaffold`, `AppBar`, `TextFormField`, `ElevatedButton` | Delivery address, city aur pincode save karne ka form. |
| **16** | **Change Password** | `lib/user/change_password.dart` | `Scaffold`, `AppBar`, `TextFormField`, `ElevatedButton` | Account security ke liye password change form. |
| **17** | **My Orders Screen** | `lib/user/my_orders.dart` | `Scaffold`, `AppBar`, `ListView`, `TextField` | Past orders ki list with order ID, date aur status badge. |
| **18** | **Order Summary Screen** | `lib/user/order_summary.dart` | `Scaffold`, `AppBar`, `SingleChildScrollView`, `ElevatedButton` | Sheet quantity selector, delivery address aur final price breakdown. |
| **19** | **Payment Screen** | `lib/user/payment.dart` | `Scaffold`, `AppBar`, `ListTile`, `ElevatedButton` | Payment options (COD, UPI, Net Banking) select karne ki screen. |
| **20** | **Order Success Screen** | `lib/user/order_success.dart` | `Scaffold`, `Icon`, `Text`, `ElevatedButton` | Order complete hone par green checkmark confirmation screen. |
| **21** | **Wishlist Screen** | `lib/user/wishlist.dart` | `Scaffold`, `AppBar`, `ListView`, `IconButton` | Saved products ki list with quick delete action. |

---

## 2. Screen-by-Screen Simple Viva Notes

### 1. Splash Screen (`lib/splash.dart`)
- **Key Widgets**:
  1. `Scaffold` — Screen ka background color aur base structure deta hai.
  2. `Image.asset` — PlyConnect ka logo show karta hai.
  3. `Text` — App name aur tagline display karta hai.
- **Viva Point**: `Future.delayed` use karke 3 seconds baad automatically Welcome screen par navigate karta hai.

---

### 2. Welcome Screen (`lib/guest/welcome.dart`)
- **Key Widgets**:
  1. `Scaffold` — Base screen container.
  2. `Image.asset` — Header logo image.
  3. `ElevatedButton` — Primary "Login" button.
  4. `OutlinedButton` — "Explore as Guest" button jo user ko bina login product browse karne deta hai.
- **Viva Point**: Naye users ko choose karne deta hai ki direct login karna hai ya pehle guest bankar explore karna hai.

---

### 3. User Login Screen (`lib/login.dart`)
- **Key Widgets**:
  1. `Scaffold` — Page layout.
  2. `Form` — Input fields ka group jo validation handle karta hai.
  3. `TextFormField` — Username/Mobile number aur Password enter karne ke input boxes.
  4. `ElevatedButton` — Login submit button.
- **Viva Point**: Simple validation check karta hai ki fields empty na hon, fir Guest Home screen par redirect kar deta hai.

---

### 4. User Signup Screen (`lib/signup.dart`)
- **Key Widgets**:
  1. `Scaffold` — Page layout structure.
  2. `Form` — Registration form validation manager.
  3. `TextFormField` — Name, Mobile, Email aur Password fields.
  4. `ElevatedButton` — "Create Account" submission button.
- **Viva Point**: New customer registration create karta hai with 10-digit mobile number validation.

---

### 5. Guest Home Screen (`lib/guest/home.dart`)
- **Key Widgets**:
  1. `Scaffold` — Main app view with background color.
  2. `AppBar` — Top bar with search action aur profile icon.
  3. `ListView` — Scrollable list of categories, promotional banner, aur products.
  4. `TextField` — Live search bar jisme type karte hi products filter hote hain.
- **Viva Point**: Guest users bina login kiye bhi saare plywood sheets aur unki prices dekh sakte hain.

---

### 6. Product Details Screen (`lib/guest/product_details.dart`)
- **Key Widgets**:
  1. `Scaffold` — Page framework with back button.
  2. `AppBar` — Product title display.
  3. `Image.asset` — High quality plywood sheet photo.
  4. `ElevatedButton` — "Enquire / Place Order" call-to-action button.
- **Viva Point**: Sheet ki thickness (16mm, 18mm, 19mm), grade (BWP, MR), aur size (8x4 ft) show karta hai.

---

### 7. Browse Products Screen (`lib/guest/browse_products.dart`)
- **Key Widgets**:
  1. `Scaffold` — Screen container.
  2. `AppBar` — Top bar with "All Products" title.
  3. `ListView` — Plywood cards ki vertical scrolling list.
  4. `TextField` — Real-time search filter box.
- **Viva Point**: Dart collection `.where()` use karke live search filter implement kiya hai.

---

### 8. Categories Screen (`lib/guest/categories_page.dart`)
- **Key Widgets**:
  1. `Scaffold` — Base screen structure.
  2. `AppBar` — "Categories" title bar.
  3. `ListView` — Category items ki clean list.
  4. `Card` (or `Container`) — Rounded card container har category ke icon aur description ke sath.
- **Viva Point**: Categories jaise MR Grade, BWR Grade, BWP Marine Grade, Commercial Ply ko classify karta hai.

---

### 9. Brand Products Screen (`lib/guest/brand_products.dart`)
- **Key Widgets**:
  1. `Scaffold` — Screen layout.
  2. `AppBar` — Brand name header.
  3. `ListView` — Us specific brand ke products ki list.
  4. `Image.asset` — Brand logo aur product photos.
- **Viva Point**: Jab user kisi brand (e.g. CenturyPly ya Greenply) par click karta hai, sirf us brand ke products dikhte hain.

---

### 10. Compare Products Screen (`lib/guest/compare_products.dart`)
- **Key Widgets**:
  1. `Scaffold` — Comparison table page layout.
  2. `AppBar` — "Compare Plywood" header.
  3. `Row` — 2 products ko side-by-side display karta hai.
  4. `ElevatedButton` — "Change Product" button to switch comparison items.
- **Viva Point**: 2 different sheets ki price, grade, aur thickness compare karke customer ko best choice choose karne me help karta hai.

---

### 11. Select Product to Compare (`lib/guest/select_product.dart`)
- **Key Widgets**:
  1. `Scaffold` — Base page.
  2. `AppBar` — "Select Sheet" title.
  3. `ListView` — Available sheets ki list.
  4. `ListTile` — Tappable row jo selected item ko comparison screen par pass karta hai.
- **Viva Point**: `Navigator.pop(context, selectedProduct)` use karke result return karta hai.

---

### 12. Contact Shop / Enquiry (`lib/guest/contact_shop.dart`)
- **Key Widgets**:
  1. `Scaffold` — Page layout.
  2. `AppBar` — "Contact Store" title.
  3. `Form` — Message aur inquiry form.
  4. `ElevatedButton` — "Send Enquiry" submit button.
- **Viva Point**: Customer directly bulk quantity quote request send kar sakta hai.

---

### 13. My Profile Screen (`lib/user/my_profile.dart`)
- **Key Widgets**:
  1. `Scaffold` — Profile page framework.
  2. `AppBar` — "My Profile" header.
  3. `ListTile` — Menu rows for My Orders, Edit Profile, Edit Address, Wishlist.
  4. `OutlinedButton` — Logout button with confirmation.
- **Viva Point**: User account ki primary navigation screen hai.

---

### 14. Edit Profile Screen (`lib/user/edit_profile.dart`)
- **Key Widgets**:
  1. `Scaffold` — Screen structure.
  2. `AppBar` — "Edit Profile" title.
  3. `Form` — Profile input fields manager.
  4. `ElevatedButton` — "Save Changes" button.
- **Viva Point**: User apna name, email aur phone update kar sakta hai jo memory me save hota hai.

---

### 15. Edit Delivery Address (`lib/user/edit_address.dart`)
- **Key Widgets**:
  1. `Scaffold` — Layout.
  2. `AppBar` — "Delivery Address" header.
  3. `TextFormField` — Address line, city, state, pincode fields.
  4. `ElevatedButton` — "Update Address" button.
- **Viva Point**: 6-digit pincode validation check karta hai.

---

### 16. Change Password Screen (`lib/user/change_password.dart`)
- **Key Widgets**:
  1. `Scaffold` — Page scaffold.
  2. `AppBar` — "Change Password" title.
  3. `TextFormField` — Old password, New password, Confirm password.
  4. `ElevatedButton` — "Update Password" button.
- **Viva Point**: New password aur Confirm password match hote hain ya nahi verify karta hai.

---

### 17. My Orders Screen (`lib/user/my_orders.dart`)
- **Key Widgets**:
  1. `Scaffold` — Orders list screen.
  2. `AppBar` — "My Orders" title.
  3. `ListView` — Customer ke past orders ki scrollable cards list.
  4. `TextField` — Order ID search field.
- **Viva Point**: Order status (Pending, Confirmed, Delivered) color-coded badge ke sath display karta hai.

---

### 18. Order Summary Screen (`lib/user/order_summary.dart`)
- **Key Widgets**:
  1. `Scaffold` — Checkout summary screen.
  2. `AppBar` — "Order Summary" header.
  3. `SingleChildScrollView` — Scrollable card view.
  4. `ElevatedButton` — "Proceed to Payment" button.
- **Viva Point**: Sheet quantity (+ / -) calculate karta hai aur total price dynamically update karta hai.

---

### 19. Payment Screen (`lib/user/payment.dart`)
- **Key Widgets**:
  1. `Scaffold` — Payment options screen.
  2. `AppBar` — "Payment Method" title.
  3. `ListTile` — Payment options (Cash on Delivery, UPI, Net Banking).
  4. `ElevatedButton` — "Pay & Place Order" button.
- **Viva Point**: Static demonstration screen jisme radio selection se payment method select hota hai.

---

### 20. Order Success Screen (`lib/user/order_success.dart`)
- **Key Widgets**:
  1. `Scaffold` — Full screen view.
  2. `Icon` — Large green success checkmark icon (`Icons.check_circle`).
  3. `Text` — "Order Placed Successfully" heading and estimated delivery date.
  4. `ElevatedButton` — "Continue Shopping" button jo wapis Home screen par redirect karta hai.
- **Viva Point**: Order place hone ke baad confirmation feedback deta hai.

---

### 21. Wishlist Screen (`lib/user/wishlist.dart`)
- **Key Widgets**:
  1. `Scaffold` — Wishlist view.
  2. `AppBar` — "Wishlist" title.
  3. `ListView` — Saved plywood sheets list.
  4. `IconButton` — Delete trash icon button to remove item from wishlist.
- **Viva Point**: `setState` use karke wishlist me se item locally remove karta hai bina app reload kiye.

---

## 3. Top 5 Most Common Viva Questions for User Section

### Q1: User aur Guest mode me kya fark hai?
- **Guest Mode**: User ko direct login kiye bina store ka catalog, prices, aur specifications browse karne deta hai.
- **User Mode**: Jab user order place karna chahta hai ya wishlist manage karna chahta hai, tab use Login ya Signup karna padta hai.

### Q2: Order Summary me price calculation kaise hoti hai?
- Formula: `Total = (Sheet Area in sq.ft) × (Price per sq.ft) × (Quantity)`
- Jab user `+` ya `-` button tap karta hai, `setState()` call hokar instantly total update kar deta hai.

### Q3: Search filtering user screens me kaise kaam karti hai?
- `TextField` ke `onChanged` me typed text capture hota hai. Dart ka `.where()` method list ke items ko check karta hai (`name.toLowerCase().contains(query)`), aur filtered list display hoti hai.

### Q4: Validation kaise kaam karta hai login aur signup me?
- `Form` widget ke sath `GlobalKey<FormState>()` use kiya hai. `_formKey.currentState!.validate()` call karne par `TextFormField` ke `validator` functions run hote hain. Agar field empty ho to error message show hota hai.

### Q5: Static app me order place karne par data kahan jata hai?
- App static hai, isliye koi real backend server ya payment gateway nahi hai. Demo ke liye local `SampleData` list me new order map append hota hai aur Order Success screen open hoti hai.
