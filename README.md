# Muskan Creations Website

A responsive gift & hamper portfolio / order enquiry website built with **HTML, CSS, JavaScript, Node.js, Express, EJS and MySQL**. PHP is not used.

## Features
- Responsive homepage, product catalogue, product detail pages and project gallery
- Product search and category filter
- Customer registration and login (passwords hashed with bcrypt)
- Order enquiry form with customer details, quantity, event date, address and notes
- Logged-in customers can see their own orders and current status
- Customer reviews with star rating
- Admin dashboard with product CRUD, order status update/delete, review moderation and customer list
- MySQL database with foreign keys and seed products/reviews

## Requirements
- Node.js LTS (18+ recommended)
- MySQL or MariaDB (WAMP can provide the MySQL service; Node.js runs the website)

## Setup on Windows / WAMP
1. Install Node.js LTS from https://nodejs.org/ and check in Command Prompt: `node -v` and `npm -v`.
2. Start WampServer and make sure its MySQL/MariaDB service is running. Apache is not required for this Node.js app.
3. Open phpMyAdmin from WAMP, choose **Import**, and import `schema.sql`. This creates the `muskan_creations` database, tables and sample products/reviews.
4. Copy `.env.example` to a new file named `.env` in the project root. Edit DB settings if your MySQL username/password differ. Typical local WAMP values are `DB_HOST=localhost`, `DB_USER=root`, `DB_PASSWORD=` (blank), `DB_NAME=muskan_creations`.
5. Open Command Prompt in the `muskan_creations_website` folder and run:
   ```bash
   npm install
   npm start
   ```
6. Open `http://localhost:3000` in your browser.

## Admin login
The app creates the admin account automatically on its first successful database connection using the values in `.env`:
- Email: `admin@muskancreations.com`
- Password: `Admin@123`

Change `ADMIN_PASSWORD` and `SESSION_SECRET` in `.env` before using this beyond a local classroom demo. If the admin account already exists, changing `.env` will not reset its password.

## Add your own photos
The seeded products use sample Unsplash image URLs. In Admin → Manage Products, replace each Image URL with a public image URL for your own Muskan Creations product. The gallery photos in `views/home.ejs` are sample images; replace their image URLs with your own hosted photo URLs. Do not use private/local phone paths as website image URLs.

## Important notes
- This is an order-request system, not an online payment gateway. Orders are enquiries until you contact the customer and confirm the final price, availability and delivery.
- For a public production launch, use HTTPS, a persistent session store, stronger validation/rate limiting, secure environment secrets, image upload storage and a real transactional email/SMS service.
- Admin access is role-protected. Customers can only view their own orders.
