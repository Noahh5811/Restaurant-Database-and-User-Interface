#Noah Horner, Final Project using Python via Thonny
#File Operations: Reading/ Writing/ Prepared Statements

#Reading
print("This is the Reading")
with open('Restaurant SQL.sql', 'r') as file:
    for line in file:
        print(line.strip())
        

#Writing
import psycopg2
import csv

#Connection to Postgres on PGAdmin
conn = psycopg2.connect(
    dbname="postgres",  
    user="postgres",        
    password="pg2099",     
    host="localhost",        
    port="5432"                   
)

cur = conn.cursor()
print("This is the Writing")
#This gets the dataset from the "Customer" Table
cur.execute('SELECT * FROM "Customer"')
rows = cur.fetchall()
for row in rows:
    print(row)

#Writes the data to a CSV file
with open('customer_data.csv', 'w', newline='') as file:
    writer = csv.writer(file)
    header = [desc[0] for desc in cur.description]
    writer.writerow(header)
    writer.writerows(rows)

print("Data exported to customer_data.csv")


# A Join and Group By Query that shows the name and phone number of customers and how many total orders they placed
query = '''
    SELECT "Customer"."Customer_id", "Customer"."Name_First", "Customer"."Name_Last", COUNT("Order"."Order_id") AS total_orders
    FROM "Customer"
    JOIN "Order" ON "Customer"."Customer_id" = "Order"."Customer_id"
    GROUP BY "Customer"."Customer_id", "Customer"."Name_First", "Customer"."Name_Last"
    ORDER BY total_orders DESC;
'''
cur.execute(query)
results = cur.fetchall()

print("Customer Order Summary:")
for row in results:
    customer_id, first_name, last_name, total_orders = row
    print(f"{first_name} {last_name} (ID: {customer_id}) placed {total_orders} orders.")


#Prepared Statements
print("This is the Prepared Statements with Validation to Insert Customers-->")
Name_First = input("Enter first name: ")
Name_Last = input("Enter last name: ")
Phone_Number = int(input("Enter phone number: "))
Address = input("Enter address: ")

#Validation
if not Name_First.isalpha():
    print("First name must only contain letters.")
elif not Name_Last.isalpha():
    print("Last name must only contain letters.")
else:
    cur.execute(
        'INSERT INTO "Customer" ("Name_First", "Name_Last", "Phone_Number", "Address") VALUES (%s, %s, %s, %s)',
        (Name_First, Name_Last, Phone_Number, Address)
        )
conn.commit()
print("Customer inserted successfully.")

cur.close()
conn.close()

#This is a Hybrid Logic Model 
#Uses SQL for Creates, Inserts, Selects, and for Filtering
#While also using python to Manipulate, Print, and Validate data




    

