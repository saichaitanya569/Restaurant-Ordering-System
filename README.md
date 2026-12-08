# Smart Restaurant Ordering & Management System (SROMS)

A modern, full-stack, responsive web application and restaurant enterprise platform that digitizes the entire hospitality lifecycle: from contactless QR table ordering and digital menu customization to real-time Kitchen Display Systems (KDS), waiter POS, cashier settlements, interactive floor plan table management, recipe Bill of Materials (BOM) inventory control, and executive analytics.

---

## 🌟 Key Features

### 1. Modern Design & Visual Identity
- **Color Theme**: Sophisticated deep dark navy (`#060A14`, `#0B132B`), crisp slate typography, and electric cyan / blue accents (`#38BDF8`, `#5BC0BE`).
- **High-Resolution Photography**: Crisp food photography showcasing Royal Awadhi Dum Biryanis, Woodfired Pizzas, Burgers, and Craft Coolers.
- **Micro-Animations & Visuals**: Fluid transitions, glowing status tags, pulsing live telemetry markers, and responsive layouts across Desktop, Tablet, and Mobile.
- **Multi-Language Support**: Instant runtime menu and UI switching between **English (EN)**, **Spanish (ES)**, **French (FR)**, and **Hindi (HI)**.

### 2. Contactless QR Table Ordering
- **Unique QR Code Generation**: Instant QR generation for Tables 1 to 12.
- **Zero App Download**: Mobile camera scans directly open the digital menu with the table number context automatically attached.
- **Table Association**: Direct order routing linking guest orders to their specific dining section (Indoor Lounge, Outdoor Patio, VIP Terrace, Cocktail Bar).
- **Printable Table Stand Mockup**: Instant acrylic stand preview with table number and QR for dining tables.

### 3. Customer Ordering & Menu Experience
- **11 Curated Categories**: Biryanis, Starters, Main Course, Vegetarian, Non-Vegetarian, Snacks, Burgers, Pizzas, Beverages, Desserts, and Value Combos.
- **Dietary & Allergen Filters**: Vegan, Gluten-Free, Halal Certified, and Nut-Safe filters.
- **Customization Engine**: Select spice levels (Mild, Medium, Hot, Fire), add gourmet toppings with live pricing, select accompaniments/sides, and enter special kitchen instructions.
- **AI Food Recommendations & Cross-Selling**: Dynamic companion pairings based on dish selections (e.g., pairing Dum Biryanis with Bhatti Murgh Starters and Smoked Mocktails).
- **Wishlist & Reordering**: Save favorite dishes and reorder historical orders with one click.

### 4. Shopping Cart, Bill Splitting & Test Payment Gateway
- **Cart Management**: Add/remove items, update quantities, calculate Subtotal, GST (5%), and Service Charges (2.5%).
- **Discount Coupons**: Validate promo codes such as `WELCOME50`, `FEAST20`, and `FLAT100` with instant discount calculations.
- **Bill Splitting Modes**:
  - **Equal Split**: Choose number of guests and calculate per-person amount.
  - **By Item Split**: Assign dishes to individual guests.
  - **Custom Split**: Custom amounts for group dining.
- **Test Sandbox Payment Gateway**:
  - **UPI**: Instant QR code display and VPA verification.
  - **Credit/Debit Cards**: Form with test validation.
  - **Digital Wallets**: Google Pay, PhonePe, Paytm, Amazon Pay.
  - **Cash**: Settle cash with server or at front cashier counter.
- **Digital Tax Invoice / Receipt**: Download, email, SMS, or print itemized tax receipts.

### 5. Kitchen Display System (KDS)
- **Real-Time Ticket Routing**: Live order arrival via Socket.IO.
- **Station Segregation**: Filter tickets by preparation station: **Grill**, **Fry**, **Cold Station**, and **Bar**.
- **Color-Coded Timers**:
  - 🟢 **Green**: Under 10 minutes (On schedule)
  - 🟡 **Amber**: 10–15 minutes (Cooking in progress)
  - 🔴 **Red**: Over 15 minutes (Overdue priority alert)
- **Item Checkboxes**: Kitchen staff can check off individual items as they are finished.
- **5-Minute Order Recall**: Completed tickets can be recalled within 5 minutes if additional changes are required.

### 6. Waiter POS Module
- **Mobile-Friendly POS**: Optimized for tablets and handheld waiter terminals.
- **Table Management**: View assigned tables, seat guest counts, and check active bills.
- **Seat Assignment**: Assign dishes to specific guest seats (Seat 1, Seat 2, etc.).
- **Course Firing**: Controls for firing courses to the kitchen (Fire Appetizers ➡️ Fire Mains ➡️ Fire Desserts).
- **One-Click Bill Request**: Call bills to notify the cashier station.

### 7. Interactive Table Management & Floor Plan
- **Real-Time Floor Plan**: Visual representation of the restaurant layout across Indoor Lounge, Outdoor Patio, VIP Terrace, and Cocktail Bar.
- **Color-Coded Statuses**:
  - 🟢 **Green**: Vacant
  - 🔵 **Blue**: Occupied
  - 🟡 **Amber**: Order Placed
  - 🔴 **Red**: Bill Requested
  - ⚪ **Grey**: Cleaning Needed
- **Live Occupancy Telemetry**: Dynamic synchronization across cashier, waiter, and admin dashboards.

### 8. Recipe Bill of Materials (BOM) & Inventory Management
- **Raw Ingredient Tracking**: Basmati Rice, Chicken, Mutton, Malai Paneer, Mozzarella, Pizza Dough, Cooking Oil, Spices, Belgian Chocolate, Coffee Beans, etc.
- **Automated BOM Deduction**: Raw ingredients are automatically deducted in real time whenever an order is confirmed.
- **Low-Stock Alerts**: Notifications when stock breaches minimum threshold levels.
- **Automated Stock Protection**: Dishes are automatically flagged as "Sold Out / Out of Stock" if raw ingredient stock is insufficient.
- **Restock Tool**: Replenish inventory with automatic restoration of food availability.

### 9. Executive Admin & Analytics Dashboard
- **8 KPI Cards**: Total Revenue, Total Orders, Total Customers, Average Order Value (AOV), Pending Orders, Available Items, Out-of-Stock Items, and Total Tables.
- **Interactive Recharts Analytics**:
  - Weekly Revenue Trends
  - Top 5 Best-Selling Food Items
  - Order Status Distribution Donut Chart
  - Peak Ordering Hours Area Chart
- **Menu Management**: Add, edit, delete food items, toggle availability, and modify prices.
- **Sales Reports**: Financial breakdown with gross sales, net revenue, GST liabilities, and payment method statistics.
- **Staff Management & Audit Trail**: Staff roster and timestamped audit logs for administrative security.

---

## 🛠️ Technology Stack

| Layer | Technologies |
|---|---|
| **Frontend** | React 18, Vite, Tailwind CSS, Recharts, Lucide Icons, Socket.IO Client |
| **Backend** | Node.js, Express.js, Socket.IO, JWT, bcryptjs, QRCode |
| **Database** | MongoDB / Mongoose with built-in zero-config embedded persistent JSON fallback |
| **Real-Time Engine** | Socket.IO bidirectional event broadcasts |

---

## 🚀 Quick Start & Execution

### Prerequisites
- Node.js (v18 or higher) installed on your system.

### One-Click Launch (Windows)
Double-click `start-sroms.bat` in the root folder, or execute:
```powershell
.\start-sroms.bat
```

### Manual Execution

#### 1. Backend Server
```powershell
cd backend
npm install
node server.js
```
The server will start on `http://localhost:5000` with the Socket.IO real-time engine active.

#### 2. Frontend Development Server (Optional)
If modifying frontend source files in development:
```powershell
cd frontend
npm install
npm run dev
```
Accessible at `http://localhost:3000` (proxied to backend on port 5000).

*Note: The production build is pre-compiled into `frontend/dist` and served directly by the backend at `http://localhost:5000`.*

---

## 🔑 Demo Login Credentials & Quick Switcher

You can use the **1-Click Multi-Role Switcher** banner at the very top of the webpage to instantly test every single role, or sign in using:

| Role | Email | Password | Primary Terminal / Access |
|---|---|---|---|
| **Administrator** | `admin@sroms.com` | `admin123` | Full Admin Analytics, Menu Control, Sales Reports, Staff |
| **Waiter** | `waiter@sroms.com` | `waiter123` | Waiter POS, Seat Assignment, Course Firing, Floor Tables |
| **Kitchen Chef** | `kitchen@sroms.com` | `kitchen123` | Kitchen Display System (KDS), Station Filters, Timers |
| **Cashier** | `cashier@sroms.com` | `cashier123` | Cashier Billing Queue, Settlement, Tax Invoices |
| **Customer** | `customer@sroms.com` | `customer123` | Digital Menu, Contactless Ordering, Wishlist, Order Tracking |

---

## 📋 Comprehensive SROMS Page Map (21 Pages & Views)

1. **Home Page**: Hero showcase, signature highlights, process workflow, table QR callout.
2. **About Restaurant**: Culinary story, master chefs, Halal certification, kitchen hygiene.
3. **Food Menu**: 11 categories, search, dietary toggles, spice filter, dish cards.
4. **Food Details Modal**: Customizer with spice selector, toppings, sides, kitchen notes, AI pairing.
5. **Shopping Cart**: Item quantity controls, coupon promo application, split bill calculator.
6. **Checkout**: Dine-in table association, diner details, order routing.
7. **Customer Login**: Secure sign-in with fast demo credentials.
8. **Customer Registration**: New diner sign-up with phone and email.
9. **Customer Profile**: Personal dining preferences, saved addresses, order history.
10. **My Orders**: Previous orders list, live telemetry shortcuts, digital receipts, reorder button.
11. **Order Tracking**: Visual progress bar, live countdown timer, kitchen station telemetry.
12. **Wishlist**: Saved favorite dishes for fast ordering.
13. **QR Table Ordering**: Contactless table ordering hub with interactive QR code generator for 12 tables.
14. **Waiter Dashboard (POS)**: Table status, seat assignments, course firing controls.
15. **Kitchen Dashboard (KDS)**: Real-time ticket queue, station filters (Grill, Fry, Cold, Bar), prep timers.
16. **Cashier Dashboard**: Table settlement queue, split bill reconciliation, payment collection.
17. **Table Management**: Visual restaurant floor plan across 4 dining zones.
18. **Inventory Management**: Raw ingredients list, low-stock warnings, BOM recipes, restock tool.
19. **Admin Dashboard**: 8 KPI cards, Recharts visualizations, menu CRUD & price control.
20. **Sales Reports**: Date range financial summaries, GST liabilities, payment method share.
21. **Staff Management**: Staff roster, role-based assignments, security audit logs.
