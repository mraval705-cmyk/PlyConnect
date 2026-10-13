# PlyConnect - Widget Documentation

Ye file batata hai ki har page me kaun kaun se Flutter widgets use hue hain
aur har page me kitne widgets hain.
Sirf wo widgets count hue hain jo code me sach me use hue hain, comment nahi.

- Total screens/files: 60
- Total widget types used: 743
- Total widget uses: 1586

## 1. Har page me kitne widgets

Widget types = alag alag widget. Total uses = wo widget kitni baar code me likha gaya.

| # | Page (file) | Lines | Widget types | Total uses |
|---|-------------|-------|--------------|------------|
| 1 | `guest/home.dart` | 518 | 24 | 78 |
| 2 | `admin/stock_management.dart` | 443 | 25 | 64 |
| 3 | `guest/browse_products.dart` | 451 | 24 | 61 |
| 4 | `admin/reports_page.dart` | 548 | 18 | 58 |
| 5 | `admin/manage_products.dart` | 397 | 26 | 56 |
| 6 | `guest/product_details.dart` | 326 | 19 | 52 |
| 7 | `user/order_summary.dart` | 368 | 20 | 49 |
| 8 | `user/my_orders.dart` | 307 | 18 | 47 |
| 9 | `admin/manage_orders.dart` | 321 | 19 | 47 |
| 10 | `admin/admin_profile.dart` | 346 | 22 | 46 |
| 11 | `guest/contact_shop.dart` | 265 | 15 | 42 |
| 12 | `signup.dart` | 332 | 18 | 42 |
| 13 | `login.dart` | 356 | 21 | 41 |
| 14 | `guest/select_product.dart` | 345 | 16 | 41 |
| 15 | `user/my_profile.dart` | 308 | 16 | 39 |
| 16 | `components/product_form.dart` | 441 | 20 | 39 |
| 17 | `user/order_success.dart` | 236 | 17 | 38 |
| 18 | `user/payment.dart` | 297 | 15 | 38 |
| 19 | `admin/manage_customers.dart` | 300 | 19 | 38 |
| 20 | `components/category_form.dart` | 303 | 20 | 36 |
| 21 | `components/brand_form.dart` | 325 | 20 | 36 |
| 22 | `admin/manage_brands.dart` | 206 | 18 | 36 |
| 23 | `guest/compare_products.dart` | 245 | 16 | 34 |
| 24 | `user/wishlist.dart` | 224 | 17 | 34 |
| 25 | `admin/edit_admin_profile.dart` | 238 | 20 | 34 |
| 26 | `admin/admin_login.dart` | 230 | 19 | 33 |
| 27 | `user/edit_address.dart` | 233 | 14 | 32 |
| 28 | `admin/manage_categories.dart` | 175 | 17 | 31 |
| 29 | `user/change_password.dart` | 254 | 16 | 30 |
| 30 | `user/edit_profile.dart` | 224 | 16 | 28 |
| 31 | `guest/welcome.dart` | 153 | 14 | 27 |
| 32 | `components/admin/product_form.dart` | 117 | 9 | 24 |
| 33 | `guest/categories_page.dart` | 179 | 11 | 22 |
| 34 | `admin/customer_details.dart` | 179 | 10 | 21 |
| 35 | `admin/admin_dashboard.dart` | 170 | 11 | 19 |
| 36 | `components/admin/order_detail_sheet.dart` | 133 | 11 | 19 |
| 37 | `admin/admin_menu_page.dart` | 195 | 10 | 18 |
| 38 | `guest/brand_products.dart` | 129 | 11 | 17 |
| 39 | `components/admin/product_card.dart` | 113 | 8 | 15 |
| 40 | `components/guest_page.dart` | 87 | 6 | 15 |
| 41 | `admin/dashboard_stats.dart` | 101 | 5 | 13 |
| 42 | `components/admin/touch_slider.dart` | 178 | 6 | 13 |
| 43 | `splash.dart` | 85 | 8 | 11 |
| 44 | `components/admin/animated_number.dart` | 85 | 4 | 10 |
| 45 | `components/admin/low_stock_row.dart` | 74 | 8 | 9 |
| 46 | `components/admin/recent_order_row.dart` | 92 | 6 | 8 |
| 47 | `components/admin/stat_card.dart` | 76 | 7 | 8 |
| 48 | `components/admin/pulsing_dot.dart` | 68 | 6 | 7 |
| 49 | `components/admin/loading_ring.dart` | 73 | 6 | 7 |
| 50 | `components/admin/section_box.dart` | 52 | 6 | 6 |
| 51 | `resources/theme_resources.dart` | 59 | 3 | 5 |
| 52 | `admin/low_stock_section.dart` | 64 | 2 | 2 |
| 53 | `admin/recent_orders_section.dart` | 35 | 2 | 2 |
| 54 | `main.dart` | 28 | 2 | 2 |
| 55 | `admin/add_product.dart` | 17 | 1 | 1 |
| 56 | `admin/add_category.dart` | 11 | 1 | 1 |
| 57 | `admin/add_brand.dart` | 19 | 1 | 1 |
| 58 | `admin/edit_product.dart` | 24 | 1 | 1 |
| 59 | `admin/edit_category.dart` | 11 | 1 | 1 |
| 60 | `admin/edit_brand.dart` | 24 | 1 | 1 |

## 2. Unit wise widgets, har page me


## Unit 2 - Layout and screens

| # | File | Widgets |
|---|------|---------|
| 1 | `admin/add_brand.dart` | StatelessWidget |
| 2 | `admin/add_category.dart` | StatelessWidget |
| 3 | `admin/add_product.dart` | StatelessWidget |
| 4 | `admin/admin_dashboard.dart` | Scaffold, AppBar, SafeArea, ListTile, Container, StatelessWidget |
| 5 | `admin/admin_login.dart` | Scaffold, AppBar, SafeArea, Column, StatefulWidget |
| 6 | `admin/admin_menu_page.dart` | Scaffold, AppBar, Column, Row, Container, StatelessWidget |
| 7 | `admin/admin_profile.dart` | Scaffold, AppBar, SafeArea, ListTile, Column, Row, Container, StatelessWidget |
| 8 | `admin/customer_details.dart` | Scaffold, AppBar, Column, Row, Container, StatelessWidget |
| 9 | `admin/dashboard_stats.dart` | Column, Row, StatelessWidget |
| 10 | `admin/edit_admin_profile.dart` | Scaffold, AppBar, SafeArea, Column, Container, StatefulWidget |
| 11 | `admin/edit_brand.dart` | StatelessWidget |
| 12 | `admin/edit_category.dart` | StatelessWidget |
| 13 | `admin/edit_product.dart` | StatelessWidget |
| 14 | `admin/low_stock_section.dart` | Column, StatelessWidget |
| 15 | `admin/manage_brands.dart` | Scaffold, AppBar, SafeArea, Column, Row, Container, StatefulWidget |
| 16 | `admin/manage_categories.dart` | Scaffold, AppBar, SafeArea, Column, Row, Container, StatefulWidget |
| 17 | `admin/manage_customers.dart` | Scaffold, AppBar, SafeArea, Column, Row, Container, StatefulWidget |
| 18 | `admin/manage_orders.dart` | Scaffold, AppBar, SafeArea, Column, Row, Container, StatefulWidget |
| 19 | `admin/manage_products.dart` | Scaffold, AppBar, SafeArea, Column, Row, Container, StatefulWidget |
| 20 | `admin/recent_orders_section.dart` | Column, StatelessWidget |
| 21 | `admin/reports_page.dart` | Scaffold, AppBar, Column, Row, Container, StatefulWidget |
| 22 | `admin/stock_management.dart` | Scaffold, AppBar, SafeArea, Column, Row, Container, StatefulWidget |
| 23 | `components/admin/animated_number.dart` | Container, StatelessWidget |
| 24 | `components/admin/loading_ring.dart` | Container, StatefulWidget |
| 25 | `components/admin/low_stock_row.dart` | Column, Row, Container, StatelessWidget |
| 26 | `components/admin/order_detail_sheet.dart` | Row, Container, StatelessWidget |
| 27 | `components/admin/product_card.dart` | Column, Row, Container, StatelessWidget |
| 28 | `components/admin/product_form.dart` | Column, Row, Container, StatelessWidget |
| 29 | `components/admin/pulsing_dot.dart` | Container, StatefulWidget |
| 30 | `components/admin/recent_order_row.dart` | Column, Row, Container, StatelessWidget |
| 31 | `components/admin/section_box.dart` | Column, Row, Container, StatelessWidget |
| 32 | `components/admin/stat_card.dart` | Column, Row, Container, StatelessWidget |
| 33 | `components/admin/touch_slider.dart` | Container, StatefulWidget |
| 34 | `components/brand_form.dart` | Scaffold, AppBar, SafeArea, Column, Row, Container, StatefulWidget |
| 35 | `components/category_form.dart` | Scaffold, AppBar, SafeArea, Column, Row, Container, StatefulWidget |
| 36 | `components/guest_page.dart` | Scaffold, AppBar, BottomNavigationBar, SafeArea, StatelessWidget |
| 37 | `components/product_form.dart` | Scaffold, AppBar, SafeArea, Column, Container, StatefulWidget |
| 38 | `guest/brand_products.dart` | Scaffold, AppBar, Column, Row, Container, StatelessWidget |
| 39 | `guest/browse_products.dart` | Scaffold, AppBar, BottomNavigationBar, Column, Row, Container, StatefulWidget |
| 40 | `guest/categories_page.dart` | Scaffold, AppBar, Column, Row, Container, StatelessWidget |
| 41 | `guest/compare_products.dart` | Scaffold, Column, Row, Container, StatelessWidget |
| 42 | `guest/contact_shop.dart` | Scaffold, ListTile, Column, Row, Container, StatelessWidget |
| 43 | `guest/home.dart` | Scaffold, AppBar, Drawer, BottomNavigationBar, SafeArea, ListTile, Column, Row, Container, StatefulWidget |
| 44 | `guest/product_details.dart` | Scaffold, AppBar, BottomNavigationBar, Column, Row, Container, StatelessWidget |
| 45 | `guest/select_product.dart` | Scaffold, Column, Row, Container, StatefulWidget |
| 46 | `guest/welcome.dart` | Scaffold, SafeArea, Column, Row, StatelessWidget |
| 47 | `login.dart` | Scaffold, AppBar, SafeArea, Column, Row, Container, StatefulWidget |
| 48 | `main.dart` | MaterialApp, StatelessWidget |
| 49 | `resources/theme_resources.dart` | AppBar |
| 50 | `signup.dart` | Scaffold, AppBar, SafeArea, Column, StatefulWidget |
| 51 | `splash.dart` | Scaffold, SafeArea, Column, StatefulWidget |
| 52 | `user/change_password.dart` | Scaffold, AppBar, SafeArea, Column, Container, StatefulWidget |
| 53 | `user/edit_address.dart` | Scaffold, AppBar, SafeArea, Column, StatefulWidget |
| 54 | `user/edit_profile.dart` | Scaffold, AppBar, SafeArea, Column, Container, StatefulWidget |
| 55 | `user/my_orders.dart` | Scaffold, Column, Row, Container, StatefulWidget |
| 56 | `user/my_profile.dart` | Scaffold, ListTile, Column, Row, Container, StatefulWidget |
| 57 | `user/order_success.dart` | Scaffold, Column, Row, Container, StatelessWidget |
| 58 | `user/order_summary.dart` | Scaffold, Column, Row, Container, StatefulWidget |
| 59 | `user/payment.dart` | Scaffold, ListTile, Column, Row, Container, StatefulWidget |
| 60 | `user/wishlist.dart` | Scaffold, Column, Row, Container, StatefulWidget |

## Unit 3 - Buttons and inputs

| # | File | Widgets |
|---|------|---------|
| 1 | `admin/admin_dashboard.dart` | IconButton, SnackBar, ScaffoldMessenger, Icon |
| 2 | `admin/admin_login.dart` | ElevatedButton, TextButton, IconButton, TextFormField, Form, SnackBar, ScaffoldMessenger, CircularProgressIndicator, Image.asset, Icon |
| 3 | `admin/admin_menu_page.dart` | Icon |
| 4 | `admin/admin_profile.dart` | ElevatedButton, TextButton, TextField, AlertDialog, SnackBar, ScaffoldMessenger, Image.asset, Icon, Divider |
| 5 | `admin/edit_admin_profile.dart` | ElevatedButton, OutlinedButton, IconButton, TextFormField, Form, SnackBar, ScaffoldMessenger, Image.asset, Icon |
| 6 | `admin/manage_brands.dart` | ElevatedButton, IconButton, TextField, SnackBar, ScaffoldMessenger, Image.asset, Icon |
| 7 | `admin/manage_categories.dart` | ElevatedButton, IconButton, TextField, SnackBar, ScaffoldMessenger, Icon |
| 8 | `admin/manage_customers.dart` | IconButton, TextField, SnackBar, ScaffoldMessenger, Icon |
| 9 | `admin/manage_orders.dart` | ElevatedButton, OutlinedButton, TextField, SnackBar, ScaffoldMessenger, Icon, Divider |
| 10 | `admin/manage_products.dart` | ElevatedButton, OutlinedButton, TextButton, IconButton, FloatingActionButton, Checkbox, TextField, AlertDialog, SnackBar, ScaffoldMessenger, Image.asset, Icon |
| 11 | `admin/reports_page.dart` | OutlinedButton, DropdownButton, Switch, SwitchListTile, showDatePicker, Icon, Divider |
| 12 | `admin/stock_management.dart` | ElevatedButton, OutlinedButton, TextButton, IconButton, TextField, AlertDialog, ExpansionTile, SnackBar, ScaffoldMessenger, LinearProgressIndicator, Icon, Divider |
| 13 | `components/admin/low_stock_row.dart` | TextButton, Icon |
| 14 | `components/admin/order_detail_sheet.dart` | IconButton, showModalBottomSheet, Icon |
| 15 | `components/admin/product_card.dart` | IconButton, Icon |
| 16 | `components/admin/product_form.dart` | ElevatedButton, OutlinedButton, TextField |
| 17 | `components/admin/stat_card.dart` | Icon |
| 18 | `components/brand_form.dart` | ElevatedButton, OutlinedButton, TextButton, TextFormField, Form, SnackBar, ScaffoldMessenger, CircularProgressIndicator, Image.asset, Icon |
| 19 | `components/category_form.dart` | ElevatedButton, OutlinedButton, TextButton, TextFormField, Form, SnackBar, ScaffoldMessenger, CircularProgressIndicator, Image.asset, Icon |
| 20 | `components/guest_page.dart` | Icon |
| 21 | `components/product_form.dart` | ElevatedButton, OutlinedButton, TextButton, DropdownButton, DropdownButtonFormField, TextFormField, Form, SnackBar, ScaffoldMessenger, CircularProgressIndicator, Image.asset, Icon |
| 22 | `guest/brand_products.dart` | OutlinedButton, Image.asset |
| 23 | `guest/browse_products.dart` | ElevatedButton, IconButton, DropdownButton, TextField, SnackBar, ScaffoldMessenger, Image.asset, Icon |
| 24 | `guest/categories_page.dart` | Image.asset, Icon |
| 25 | `guest/compare_products.dart` | ElevatedButton, OutlinedButton, SnackBar, ScaffoldMessenger, Image.asset |
| 26 | `guest/contact_shop.dart` | ElevatedButton, SnackBar, ScaffoldMessenger, Image.asset, Icon, Divider |
| 27 | `guest/home.dart` | ElevatedButton, TextButton, IconButton, TextField, SnackBar, ScaffoldMessenger, Image.asset, Icon |
| 28 | `guest/product_details.dart` | ElevatedButton, OutlinedButton, IconButton, SnackBar, ScaffoldMessenger, Image.asset, Icon, Divider |
| 29 | `guest/select_product.dart` | ElevatedButton, DropdownButton, TextField, SnackBar, ScaffoldMessenger, Image.asset, Icon |
| 30 | `guest/welcome.dart` | ElevatedButton, OutlinedButton, Image.asset, Icon |
| 31 | `login.dart` | ElevatedButton, TextButton, IconButton, TextFormField, Form, SnackBar, ScaffoldMessenger, CircularProgressIndicator, Icon |
| 32 | `resources/theme_resources.dart` | ElevatedButton, OutlinedButton |
| 33 | `signup.dart` | ElevatedButton, TextButton, TextFormField, Form, SnackBar, ScaffoldMessenger, CircularProgressIndicator, Image.asset, Icon |
| 34 | `splash.dart` | CircularProgressIndicator, Image.asset |
| 35 | `user/change_password.dart` | ElevatedButton, OutlinedButton, IconButton, TextFormField, Form, SnackBar, ScaffoldMessenger, Icon |
| 36 | `user/edit_address.dart` | ElevatedButton, OutlinedButton, TextFormField, Form, SnackBar, ScaffoldMessenger, Icon |
| 37 | `user/edit_profile.dart` | ElevatedButton, OutlinedButton, TextFormField, Form, SnackBar, ScaffoldMessenger, Icon |
| 38 | `user/my_orders.dart` | ElevatedButton, OutlinedButton, TextField, SnackBar, ScaffoldMessenger, Image.asset, Icon, Divider |
| 39 | `user/my_profile.dart` | TextButton, SnackBar, ScaffoldMessenger, Icon, Divider |
| 40 | `user/order_success.dart` | ElevatedButton, OutlinedButton, TextButton, SnackBar, ScaffoldMessenger, Image.asset, Icon, Divider |
| 41 | `user/order_summary.dart` | ElevatedButton, TextButton, IconButton, TextField, TextFormField, Form, SnackBar, ScaffoldMessenger, Image.asset, Icon, Divider |
| 42 | `user/payment.dart` | ElevatedButton, OutlinedButton, SnackBar, ScaffoldMessenger, Image.asset, Icon |
| 43 | `user/wishlist.dart` | ElevatedButton, OutlinedButton, IconButton, SnackBar, ScaffoldMessenger, Image.asset, Icon, Divider |

## Unit 4 - Positioning and lists

| # | File | Widgets |
|---|------|---------|
| 1 | `admin/admin_dashboard.dart` | ListView |
| 2 | `admin/admin_login.dart` | Center, Align, SizedBox, SingleChildScrollView |
| 3 | `admin/admin_menu_page.dart` | SizedBox, Expanded, ListView |
| 4 | `admin/admin_profile.dart` | Center, Padding, SizedBox, Expanded, SingleChildScrollView |
| 5 | `admin/customer_details.dart` | Center, SizedBox, Expanded, SingleChildScrollView |
| 6 | `admin/dashboard_stats.dart` | SizedBox, Expanded |
| 7 | `admin/edit_admin_profile.dart` | Center, SizedBox, Stack, Positioned, SingleChildScrollView |
| 8 | `admin/manage_brands.dart` | Padding, SizedBox, Expanded, ListView |
| 9 | `admin/manage_categories.dart` | Padding, SizedBox, Expanded, ListView |
| 10 | `admin/manage_customers.dart` | Center, Padding, SizedBox, Expanded, ListView, FutureBuilder, RefreshIndicator |
| 11 | `admin/manage_orders.dart` | Padding, SizedBox, Expanded, ListView, SingleChildScrollView |
| 12 | `admin/manage_products.dart` | Center, Padding, SizedBox, Expanded, ListView, Wrap |
| 13 | `admin/reports_page.dart` | Padding, SizedBox, Expanded, Table, SingleChildScrollView |
| 14 | `admin/stock_management.dart` | Center, Align, Padding, SizedBox, Expanded, ListView |
| 15 | `components/admin/loading_ring.dart` | Align, SizedBox |
| 16 | `components/admin/low_stock_row.dart` | SizedBox, Expanded |
| 17 | `components/admin/order_detail_sheet.dart` | Center, Padding, SizedBox, ListView, Table |
| 18 | `components/admin/product_card.dart` | SizedBox, Expanded |
| 19 | `components/admin/product_form.dart` | SizedBox, Expanded |
| 20 | `components/admin/recent_order_row.dart` | SizedBox, Expanded |
| 21 | `components/admin/section_box.dart` | SizedBox, Expanded |
| 22 | `components/admin/stat_card.dart` | SizedBox, Expanded |
| 23 | `components/admin/touch_slider.dart` | SizedBox, Stack, Positioned, LayoutBuilder |
| 24 | `components/brand_form.dart` | SizedBox, Expanded, SingleChildScrollView |
| 25 | `components/category_form.dart` | SizedBox, Expanded, SingleChildScrollView |
| 26 | `components/product_form.dart` | SizedBox, SingleChildScrollView |
| 27 | `guest/brand_products.dart` | SizedBox, Expanded, ListView |
| 28 | `guest/browse_products.dart` | Align, Padding, SizedBox, Expanded, Stack, Positioned, SingleChildScrollView, Wrap, LayoutBuilder |
| 29 | `guest/categories_page.dart` | SizedBox, Expanded, ListView |
| 30 | `guest/compare_products.dart` | Padding, SizedBox, Expanded, Table, SingleChildScrollView, LayoutBuilder |
| 31 | `guest/contact_shop.dart` | SizedBox, Expanded, SingleChildScrollView |
| 32 | `guest/home.dart` | Padding, SizedBox, ListView, SingleChildScrollView, Wrap, LayoutBuilder |
| 33 | `guest/product_details.dart` | Padding, SizedBox, Expanded, SingleChildScrollView |
| 34 | `guest/select_product.dart` | Padding, SizedBox, Expanded, SingleChildScrollView |
| 35 | `guest/welcome.dart` | Padding, SizedBox, ConstrainedBox, SingleChildScrollView, LayoutBuilder |
| 36 | `login.dart` | Align, SizedBox, Expanded, SingleChildScrollView, Wrap |
| 37 | `signup.dart` | Center, SizedBox, SingleChildScrollView, Wrap |
| 38 | `splash.dart` | Center, SizedBox |
| 39 | `user/change_password.dart` | SizedBox, SingleChildScrollView |
| 40 | `user/edit_address.dart` | SizedBox, SingleChildScrollView |
| 41 | `user/edit_profile.dart` | Center, SizedBox, SingleChildScrollView |
| 42 | `user/my_orders.dart` | Padding, SizedBox, Expanded, ListView, SingleChildScrollView |
| 43 | `user/my_profile.dart` | Center, Padding, SizedBox, Expanded, SingleChildScrollView |
| 44 | `user/order_success.dart` | Padding, SizedBox, Expanded, SingleChildScrollView |
| 45 | `user/order_summary.dart` | Padding, SizedBox, Expanded, SingleChildScrollView |
| 46 | `user/payment.dart` | SizedBox, Expanded, SingleChildScrollView |
| 47 | `user/wishlist.dart` | Padding, SizedBox, Expanded, ListView |

## Unit 5 - Animation

| # | File | Widgets |
|---|------|---------|
| 1 | `admin/manage_products.dart` | AnimatedSize |
| 2 | `components/admin/animated_number.dart` | Tween, TweenAnimationBuilder |
| 3 | `components/admin/loading_ring.dart` | AnimatedBuilder, AnimationController |
| 4 | `components/admin/pulsing_dot.dart` | AnimationController, Tween, FadeTransition, ScaleTransition |

## 3. Syllabus widgets not used anywhere

- Card
- CheckboxListTile
- RadioListTile
- Radio
- Slider
- SimpleDialog
- AspectRatio
- FittedBox
- Flexible
- GridView
- CustomScrollView
- SliverAppBar
- Builder
- StreamBuilder
- ReorderableListView
- AnimatedContainer
- AnimatedOpacity
- AnimatedAlign
- AnimatedScale
- AnimatedRotation
- AnimatedList
- AnimatedSwitcher
- SlideTransition
- Hero
