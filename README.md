# 🏪 StoreKeeper

**StoreKeeper** is a beautifully designed Flutter inventory management app built to help users easily manage their store products — including adding, editing, deleting, and exporting product data to CSV. The app supports **pure dark mode**, smooth **fade transitions**, and uses **Provider** for state management alongside **SharedPreferences** for persistent theme settings.

---

## ✨ Features

* 🧾 **Add, Edit, and Delete Products** — Manage your store’s product list with quantity and price tracking.
* 💾 **Export to CSV** — Save your product list as a CSV file (with columns for Name, Quantity, and Price).
* 🌓 **Dark Mode Support** — Toggle between light and pure dark themes using a smooth provider-based theme switch.
* ⚙️ **Settings Page** — Includes a clean, simple interface for toggling dark mode.
* 🧭 **Smooth Transitions** — Screen changes include elegant fade animations for a better UX.
* ❗ **Delete Confirmation Dialog** — Prevent accidental deletions with a themed confirmation dialog.
* 📦 **Persistent Theme Storage** — Keeps user preference saved even after app restart.
* 💚 **Material 3 Design** — Modern, consistent look and feel with Flutter’s Material 3 UI system.

---

## 📱 Screens

1. **Product List Page** — View, add, edit, delete, and export your inventory list.
2. **Add/Edit Product Page** — Input product details such as name, quantity, and price.
3. **Product Details Page** — View complete product information.
4. **Settings Page** — Toggle between light and dark modes.
5. **Floating Icon (Top Right)** — Quick access to Settings with a fade transition.

---

## ⚙️ Tech Stack

* **Framework:** Flutter (Material 3)
* **State Management:** Provider
* **Persistent Storage:** SharedPreferences
* **File Export:** CSV (via `csv` package)
* **IDE:** Visual Studio Code / Android Studio

---

## 🧩 Folder Structure

```
lib/
├─ main.dart
├─ models/
│  └─ product.dart
├─ providers/
│  └─ product_provider.dart
│  └─ theme_provider.dart
├─ screens/
   ├─ product_list_page.dart
   ├─ add_edit_product_page.dart
   ├─ product_details_page.dart
   └─ settings_page.dart
```

---

## 🚀 Getting Started

### **1️⃣ Clone the Repository**

```bash
git clone https://github.com/Abdoul2146/storekeeper.git
cd storekeeper
```

### **2️⃣ Install Dependencies**

```bash
flutter pub get
```

### **3️⃣ Run the App**

```bash
flutter run
```

### **4️⃣ Build Release APK**

```bash
flutter build apk --release
```
---
link to apk: https://drive.google.com/file/d/1NH_9AzczxwaXamf1bQw0ov3moBch7zuR/view?usp=drivesdk

Link to video demo: https://drive.google.com/file/d/1OV9dZpjImm8ovDkP90SeKI_c8hXUaZdl/view?usp=drivesdk

---

## 💾 Export to CSV

The app lets you export your entire product list into a `.csv` file saved in your device’s Downloads folder.
Each row contains:

```
Product Name | Quantity | Price
```

---

## 🌙 Dark Mode Implementation

* Controlled using **Provider (`theme_provider.dart`)**.
* User preference stored with **SharedPreferences**.
* Changes instantly apply across all screens.
* Supports **pure dark mode** for AMOLED displays.

---

## 🧠 Developer Notes

* Fade transitions are handled with `PageRouteBuilder` for smooth navigation.
* A floating icon at the top right opens the Settings page.
* Confirmation dialogs follow the app’s Material color scheme for visual harmony.
* The app was developed with performance and simplicity in mind.

---

## 👨‍💻 Author

**Abdulhakim Abdurrazak Sulaiman**
*Mobile Developer | Backend and AI developer | Cybersecurity Enthusiast*
🔗 [LinkedIn](https://www.linkedin.com/in/abdulhakim-abdurrazak-sulaiman-98bb38242/)

---

## 📜 License

This project is open-source under the **MIT License**.
You’re free to use, modify, and distribute it as long as credit is given.
