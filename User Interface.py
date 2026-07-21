#User Interface for Final Project

def UI():
    print("Welcome to the Restaurant Ordering System!")
    while True:
        print("\nPlease choose an option:")
        print("1. Place an order")
        print("2. Check order status")
        print("3. Exit")
        
        user_choice = input("Enter your choice (1/2/3): ")

        if user_choice == '1':
            place_order()
        elif user_choice == '2':
            check_order_status()
        elif user_choice == '3':
            print("Thank you, enjoy your food fellow customer!")
            break
        else:
            print("Invalid choice. Please try again.")

def place_order():
    print("\n--- Place Your Order ---")
    customer_name = input("Enter your name: ")
    item_name = input("Enter the item you want to order: ")
    quantity = int(input("Enter the quantity: "))
    print(f"\nThank you, {customer_name}! You ordered {quantity} {item_name}(s).")

def check_order_status():
    print("\n--- Check Order Status ---")
    order_id = input("Enter your order ID: ")
    print(f"Checking status for order ID: {order_id}... ")