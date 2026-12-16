# Manual QA Test Suite — DemoBlaze E-Commerce

* **System Under Test (SUT):** DemoBlaze (`https://www.demoblaze.com`)
* **Scope:** Functional, UI, Boundary Value Analysis, and Equivalence Partitioning
* **Environment:** Desktop Web Browser

> **Execution Note:** Cases marked as `Fail` were executed and evidenced with screenshots in the `evidence/` folder. Remaining cases are designed and ready for execution (`Pending`).

## Test Cases Matrix

| Test ID | Module | Test Scenario | Technique | Preconditions | Input Data | Test Steps | Expected Result | Status |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **TC-01** | Sign Up | Register a new user with valid credentials | Positive / Equivalence Partitioning | User is on home page, not logged in | Unique username, valid password | 1. Click **Sign up**.<br>2. Enter username and password.<br>3. Click **Sign up**. | System displays alert `"Sign up successful."` and creates the account. | Pending |
| **TC-02** | Sign Up | Register with an already existing username | Negative / Equivalence Partitioning | Username already exists | Existing username, any password | 1. Click **Sign up**.<br>2. Enter existing username and password.<br>3. Click **Sign up**. | System rejects registration and displays `"This user already exist."` | Pending |
| **TC-03** | Sign Up | Submit registration with empty fields | Boundary Value Analysis (Empty) | Sign up modal is open | Empty username, empty password | 1. Leave both fields blank.<br>2. Click **Sign up**. | System blocks submission and displays `"Please fill out Username and Password."` | Pending |
| **TC-04** | Login | Log in with valid username and password | Positive / Equivalence Partitioning | User account exists | Registered username & valid password | 1. Click **Log in**.<br>2. Enter credentials.<br>3. Click **Log in**. | Modal closes and header shows `"Welcome [username]"`. | Pending |
| **TC-05** | Login | Attempt login with an incorrect password | Negative / Equivalence Partitioning | User account exists | Valid username, wrong password | 1. Click **Log in**.<br>2. Enter username and wrong password.<br>3. Click **Log in**. | System denies access and displays `"Wrong password."` | Pending |
| **TC-06** | Login | Attempt login with a non-existent username | Negative / Equivalence Partitioning | Username is not registered | Unregistered username, any password | 1. Click **Log in**.<br>2. Enter unregistered username and password.<br>3. Click **Log in**. | System denies access and displays `"User does not exist."` | Pending |
| **TC-07** | Catalog | Filter products by category (Laptops) | Positive Functional | User is on home page | Category: `Laptops` | 1. Click **Laptops** under Categories.<br>2. Observe product list. | Catalog updates to display only laptop products. | Pending |
| **TC-08** | Catalog | Open product details page | Positive Functional | Products are visible | Product: `Samsung galaxy s6` | 1. Click on a product title. | Detail page shows title, price, description, and **Add to cart** button. | Pending |
| **TC-09** | Cart | Add a product to the shopping cart | Positive Functional | User is on a product detail page | 1 selected item | 1. Click **Add to cart**.<br>2. Accept alert.<br>3. Open **Cart**. | Alert `"Product added"` appears and item is listed with its price. | Pending |
| **TC-10** | Cart | Remove a product from the shopping cart | Positive Functional | At least 1 item is in Cart | Existing cart item | 1. Open **Cart**.<br>2. Click **Delete** next to the item. | Item is removed and Total updates to empty/zero. | Pending |
| **TC-11** | Checkout | Attempt to place an order with an empty cart | Boundary Value Analysis (Zero items) | Shopping cart has 0 items | Empty cart | 1. Open **Cart** with no items.<br>2. Click **Place Order**. | **Place Order** button should be disabled or show an empty-cart warning. | **Fail (BUG-02)** |
| **TC-12** | Checkout | Complete purchase with valid order details | Positive Functional | At least 1 item is in Cart | Valid Name, Country, City, Card, Month, Year | 1. Open **Cart** and click **Place Order**.<br>2. Complete all fields.<br>3. Click **Purchase**. | Confirmation modal shows `"Thank you for your purchase!"`, Order ID, and Amount. | Pending |
| **TC-13** | Checkout | Submit order leaving mandatory Name and Credit Card blank | Negative / Equivalence Partitioning | Place Order modal open with item in Cart | Blank Name & Credit Card | 1. Leave **Name** and **Credit card** blank.<br>2. Click **Purchase**. | System blocks purchase and displays `"Please fill out Name and Creditcard."` | Pending |
| **TC-14** | Checkout | Enter non-numeric characters in Credit Card field | Negative / Equivalence Partitioning | Place Order modal open with item in Cart | Credit card: `ABCDEFG` | 1. Enter valid Name.<br>2. Type `ABCDEFG` in **Credit card**.<br>3. Click **Purchase**. | System should validate numeric format and reject non-numeric input. | Pending |
| **TC-15** | Contact | Send a valid inquiry through Contact form | Positive Functional | User is on home page | Valid Email, Name, Message | 1. Click **Contact**.<br>2. Fill in all fields.<br>3. Click **Send message**. | System displays confirmation alert `"Thanks for the message!!"`. | Pending |
| **TC-16** | Contact | Submit Contact form with all fields empty | Boundary Value Analysis (Empty) | Contact modal is open | Empty Email, Name, Message | 1. Leave all fields blank.<br>2. Click **Send message**. | System should block submission and require valid input before sending. | **Fail (BUG-01)** |
