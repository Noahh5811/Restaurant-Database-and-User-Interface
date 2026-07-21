-- RESTAURANT TABLE
CREATE TABLE IF NOT EXISTS "Restaurant" (
    "Name" varchar(255) NOT NULL,
    "Location" varchar(255) NOT NULL,
    "Description" varchar(255) NOT NULL,
    "Hours" varchar(255) NOT NULL,
	PRIMARY KEY ("Restaurant_id")
);

-- MENU TABLE
CREATE TABLE IF NOT EXISTS "Menu" (
    "Restaurant_id" bigint NOT NULL,
    "Item_Name" varchar(255) NOT NULL,
    "Category" varchar(255) NOT NULL,
    "Description" varchar(255) NOT NULL,
    "Price" numeric(10,0) NOT NULL,
    "Availability" boolean NOT NULL,
    FOREIGN KEY ("Restaurant_id") REFERENCES "Restaurant"("Restaurant_id"),
	PRIMARY KEY ("Menu_id")
);

-- CUSTOMER TABLE
CREATE TABLE IF NOT EXISTS "Customer" (
    "Name_First" varchar(255) NOT NULL,
    "Name_Last" varchar(255) NOT NULL,
    "Phone_Number" bigint NOT NULL,
    "Address" varchar(255) NOT NULL,
	PRIMARY KEY ("Customer_id")
);

-- ORDER TABLE
CREATE TABLE IF NOT EXISTS "Order" (
    "Customer_id" bigint NOT NULL,
    "Menu_id" bigint NOT NULL,
    "Item_Name" varchar(255) NOT NULL,
    "Order_Date" bigint NOT NULL,
    "Order_Time" bigint NOT NULL,
    "Total_Price" numeric(10,0) NOT NULL,
    "Status" varchar(255) NOT NULL,
    FOREIGN KEY ("Customer_id") REFERENCES "Customer"("Customer_id"),
    FOREIGN KEY ("Menu_id") REFERENCES "Menu"("Menu_id"),
	PRIMARY KEY ("Order_id")
);

-- ORDER_ITEMS TABLE
CREATE TABLE IF NOT EXISTS "Order_Items" (
    "Order_id" bigint NOT NULL,
    "Quantity" bigint NOT NULL,
    "Subtotal" numeric(10,0) NOT NULL,
    FOREIGN KEY ("Order_id") REFERENCES "Order"("Order_id"),
	PRIMARY KEY ("Order_Items_id")
);

-- PAYMENT TABLE
CREATE TABLE IF NOT EXISTS "Payment" (
    "Order_id" bigint NOT NULL,
    "Customer_id" bigint NOT NULL,
    "Method" varchar(255) NOT NULL,
    "Date" varchar(255) NOT NULL,
    "Status" varchar(255) NOT NULL,
    FOREIGN KEY ("Order_id") REFERENCES "Order"("Order_id"),
    FOREIGN KEY ("Customer_id") REFERENCES "Customer"("Customer_id"),
	PRIMARY KEY ("Payment_id")
	);

-- RECEIPT TABLE
CREATE TABLE IF NOT EXISTS "Receipt" (
    "Date" bigint NOT NULL,
    "Time" bigint NOT NULL,
    "Customer_id" bigint NOT NULL,
    "Order_id" bigint NOT NULL,
    FOREIGN KEY ("Customer_id") REFERENCES "Customer"("Customer_id"),
    FOREIGN KEY ("Order_id") REFERENCES "Order"("Order_id"),
	PRIMARY KEY ("Receipt_id")
);

-- TRANSACTIONS TABLE
CREATE TABLE IF NOT EXISTS "Transactions" (
    "Item_Name" varchar(255) NOT NULL,
    "Quantity" bigint NOT NULL,
    "Receipt_id" bigint NOT NULL,
    FOREIGN KEY ("Receipt_id") REFERENCES "Receipt"("Receipt_id"),
	PRIMARY KEY ("Transaction_id")
);

ALTER TABLE "Menu" ADD CONSTRAINT "fk_menu_restaurant" FOREIGN KEY ("Restaurant_id") REFERENCES "Restaurant"("Restaurant_id");

ALTER TABLE "Order" ADD CONSTRAINT "fk_order_customer" FOREIGN KEY ("Customer_id") REFERENCES "Customer"("Customer_id");

ALTER TABLE "Order" ADD CONSTRAINT "fk_order_menu" FOREIGN KEY ("Menu_id") REFERENCES "Menu"("Menu_id");

ALTER TABLE "Order_Items" ADD CONSTRAINT "fk_order_items_order" FOREIGN KEY ("Order_id") REFERENCES "Order"("Order_id");

ALTER TABLE "Payment" ADD CONSTRAINT "fk_payment_order" FOREIGN KEY ("Order_id") REFERENCES "Order"("Order_id");

ALTER TABLE "Payment" ADD CONSTRAINT "fk_payment_customer" FOREIGN KEY ("Customer_id") REFERENCES "Customer"("Customer_id");

ALTER TABLE "Receipt" ADD CONSTRAINT "fk_receipt_customer" FOREIGN KEY ("Customer_id") REFERENCES "Customer"("Customer_id");

ALTER TABLE "Receipt" ADD CONSTRAINT "fk_receipt_order" FOREIGN KEY ("Order_id") REFERENCES "Order"("Order_id");

ALTER TABLE "Transactions" ADD CONSTRAINT "fk_transactions_receipt" FOREIGN KEY ("Receipt_id") REFERENCES "Receipt"("Receipt_id");


--Inserts
INSERT INTO "Restaurant" ("Name", "Location", "Description", "Hours") 
VALUES 
('Pizza Palace', '123 Main St', 'Best pizza in town', '10 AM - 10 PM'),
('Burger Haven', '456 Elm St', 'Juicy burgers and fries', '11 AM - 11 PM');

INSERT INTO "Menu" ("Restaurant_id", "Item_Name", "Category", "Description", "Price", "Availability") 
VALUES 
(1, 'Pepperoni Pizza', 'Pizza', 'Classic pepperoni with cheese', 12, TRUE),
(1, 'Veggie Pizza', 'Pizza', 'Loaded with fresh vegetables', 11, TRUE),
(2, 'Cheeseburger', 'Burgers', 'Beef patty with melted cheese', 8, TRUE),
(2, 'Fries', 'Sides', 'Crispy golden fries', 3, TRUE);

INSERT INTO "Customer" ("Name_First", "Name_Last", "Phone_Number", "Address") 
VALUES 
('John', 'Doe', 1234567890, '789 Pine St'),
('Jane', 'Smith', 9876543210, '321 Oak St');

INSERT INTO "Order" ("Customer_id", "Menu_id", "Item_Name", "Order_Date", "Order_Time", "Total_Price", "Status") 
VALUES 
(1, 1, 'Pepperoni Pizza', 20250312, 1830, 12, 'Processing'),
(2, 3, 'Cheeseburger', 20250313, 1230, 8, 'Completed');

INSERT INTO "Order_Items" ("Order_id", "Quantity", "Subtotal") 
VALUES 
(1, 2, 24),
(2, 1, 8);

INSERT INTO "Payment" ("Order_id", "Customer_id", "Method", "Date", "Status") 
VALUES 
(1, 1, 'Credit Card', '2025-03-12', 'Paid'),
(2, 2, 'Cash', '2025-03-13', 'Paid');

INSERT INTO "Receipt" ("Date", "Time", "Customer_id", "Order_id") 
VALUES 
(20250312, 1845, 1, 1),
(20250313, 1245, 2, 2);

INSERT INTO "Transactions" ("Item_Name", "Quantity", "Receipt_id")
VALUES ('Cheeseburger', 2, 1);


--Updates
UPDATE "Restaurant"
SET "Hours" = '9am - 11pm'
WHERE "Restaurant_id" = 1;

UPDATE "Transactions"
SET "Quantity" = 3
WHERE "Transaction_id" = 1;


--Selects
SELECT "Item_Name", "Category", "Price"
FROM "Menu"
WHERE "Restaurant_id" = 1  
ORDER BY "Price" DESC;  

SELECT "Customer_id", COUNT("Order_id") AS "Total_Orders"
FROM "Order"
GROUP BY "Customer_id"
ORDER BY "Total_Orders" DESC;  

SELECT "Order_id", "Customer_id", "Total_Price", "Status"
FROM "Order"
WHERE "Status" = 'Completed' 
ORDER BY "Total_Price" DESC;  

SELECT "Restaurant"."Name", "Menu"."Item_Name"
FROM "Restaurant"
JOIN "Menu" ON "Restaurant"."Restaurant_id" = "Menu"."Restaurant_id";

SELECT "Restaurant"."Name", COUNT("Menu"."Item_Name") AS "Item_Count"
FROM "Restaurant"
JOIN "Menu" ON "Restaurant"."Restaurant_id" = "Menu"."Restaurant_id"
GROUP BY "Restaurant"."Name";

-- This Selects the Customer Name, Counts their order, and sums the total on a certain date
SELECT "Customer"."Name_First" || ' ' || "Customer"."Name_Last" AS "Customer_Name",
COUNT("Order"."Order_id") AS "Total_Orders",
SUM("Order"."Total_Price") AS "Total_Spent"
FROM "Customer"
JOIN "Order" ON "Customer"."Customer_id" = "Order"."Customer_id"
JOIN "Menu" ON "Order"."Menu_id" = "Menu"."Menu_id"
WHERE to_timestamp("Order"."Order_Date") > '2024-01-01' 
GROUP BY "Customer"."Customer_id"
ORDER BY "Total_Spent" DESC;









