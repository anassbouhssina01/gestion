-- Products Table: Stores product information.
CREATE TABLE IF NOT EXISTS Products (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    price REAL NOT NULL,
    stock INTEGER NOT NULL,
    sku TEXT UNIQUE,
    photo_path TEXT
);

-- Sales Table: Records each sale transaction.
CREATE TABLE IF NOT EXISTS Sales (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    date TEXT NOT NULL DEFAULT (datetime('now', 'localtime')),
    total_amount REAL NOT NULL
);

-- SaleItems Table: A junction table to link products to sales.
CREATE TABLE IF NOT EXISTS SaleItems (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    sale_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL,
    price REAL NOT NULL, -- Price of the product at the time of sale.
    FOREIGN KEY (sale_id) REFERENCES Sales(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES Products(id) ON DELETE RESTRICT
);

-- WebOrders Table: Stores orders imported from Google Sheets to avoid duplicates.
CREATE TABLE IF NOT EXISTS WebOrders (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    sheet_row_id TEXT UNIQUE NOT NULL, -- A unique identifier from the Google Sheet row.
    customer_info TEXT,
    order_details TEXT,
    status TEXT NOT NULL DEFAULT 'new', -- Can be 'new', 'processed', 'cancelled'.
    imported_at TEXT NOT NULL DEFAULT (datetime('now', 'localtime'))
);
