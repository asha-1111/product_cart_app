# Product Cart App (Provider)

Flutter shopping cart app using `provider` + `ChangeNotifier`. No backend, API or database.

## Run
Platform folders (android/ios/web) are not included. From inside this folder run:

    flutter create .
    flutter pub get
    flutter run

(`flutter create .` keeps the existing `lib/`, `pubspec.yaml` and `test/` files.)

## Structure
- `lib/providers/cart_provider.dart` – CartProvider (cart state, totals, 10% discount above ৳2000)
- `lib/providers/product_provider.dart` – search + category filter state (bonus)
- `lib/screens/` – Product list screen, Cart screen
- `lib/widgets/` – product card, cart tile, cart summary, AppBar cart badge
- `lib/data/products_data.dart` – local product list (10 products)
