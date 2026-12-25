
# E-Commerce Sales Analysis Using SQL

## Project Overview

This project explores an e-commerce dataset containing 1,200 transactions to uncover insights into sales performance, customer behaviour, product performance, payment methods, and referral sources.
Using PostgreSQL, I queried and analysed the data to identify patterns and trends that could help understand the business's performance.

## Tools & Technologies

- **PostgreSQL:** Relational database management and SQL analysis.
- **SQL:** Data querying, aggregation, filtering, and analysis.
- **Python:** Automating CSV data import into PostgreSQL using `psycopg`.
- **Visual Studio Code:** Writing and managing SQL and Python scripts.
- **Git & GitHub:** Version control, code hosting, and project documentation.

## Business Questions

The analysis focused on answering the following questions:

1. What is the overall gross order value and average order value?
2. How does gross order value change over time?
3. Which products generate the highest gross order value?
4. What is the distribution of order statuses?
5. How many distinct and repeat customers are present?
6. How do payment methods perform in terms of order value?
7. Which referral sources generate the highest order value?
8. What is the order value from shipped and delivered orders across products, payment methods, and referral sources?

## Key Findings

### Overall Order Value
- Total gross order value across all 1,200 recorded orders: **$1,264,761.96**.
- Average order value across all recorded orders: **$1,053.97**.
- June 2024 recorded the highest monthly gross order value among the identified months, at **$68,068.54**.

### Product Performance
- Chair recorded the highest gross order value at **$195,620.11**.
- Printer followed closely with **$195,612.61**.
- Laptop ranked third with **$192,126.56**.

### Customer Behaviour
- The dataset contained **1,189 distinct customers** across 1,200 orders.
- **11 customers** had multiple recorded orders.

### Order Status Distribution
- Cancelled: 250 orders (20.83%).
- Returned: 247 orders (20.58%).
- Pending: 237 orders (19.75%).
- Shipped: 235 orders (19.58%).
- Delivered: 231 orders (19.25%).

### Payment Method Analysis
- Credit Card recorded the highest gross order value at **$263,847.63**.
- Debit Card recorded the lowest gross order value at **$232,361.18**.
- Online payments were the most frequently used, with **258 orders**.
- Gift Card was the least used payment method, with **230 orders**.
- Credit Card recorded the highest average order value at **$1,128**, while Debit Card recorded the lowest at **$1,002**.

### Referral Source Analysis
- Instagram generated the highest number of orders, with **259 orders**.
- Referral generated the fewest orders, with **222 orders**.
- Instagram recorded the highest gross order value at **$275,285.45**.
- Referral recorded the lowest gross order value at **$226,815.58**.
- Facebook recorded the highest average order value at **$1,098.29**, while Referral recorded the lowest at **$1,021.69**.

## Additional Analysis: Shipped and Delivered Orders

The following findings are based only on orders with a status of Shipped or Delivered.

### Overall Performance
- Total gross order value from shipped and delivered orders: **$488,759.90**.
- October 2023 recorded the highest monthly order value at **$36,899.08**.

### Product Performance
- Printer recorded the highest order value at **$82,452.14**.

### Payment Method Analysis
- Online payments recorded the highest order value at **$123,570.92**.
- Credit Card recorded the lowest order value at **$87,571.26**.

### Referral Source Analysis
- Referral recorded the highest order value at **$58,417.01**.
- Email recorded the lowest order value at **$35,594.15**.

## Project Structure

```text
Project-3-SQL-Analysis/
│
├── Project_3.sql
├── Project_3_ecommerce_dataset.csv
├── import_data.py
└── README.md
```

## How to Use

### Prerequisites
- PostgreSQL
- Python
- Python package: `psycopg`

### Setup and Execution

1. Clone this repository to your local machine.
2. Open the project folder in VS Code.
3. Create a PostgreSQL database.
4. Open `Project_3.sql` in pgAdmin or your preferred PostgreSQL environment and execute the `CREATE TABLE` statement to create the `ecommerce_orders` table.
5. Install the required Python package:

   ```bash
   pip install "psycopg[binary]"
   ```

6. Run the Python import script from the project folder:

   ```bash
   py import_data.py
   ```

7. Enter your local PostgreSQL password when prompted.
8. Once the data import is successful, execute the remaining SQL queries in `Project_3.sql` to reproduce the analysis.

**Note:** Ensure your PostgreSQL connection details in `import_data.py` match your local database configuration. The CSV dataset and Python script should remain in the same project folder.

## Conclusion

This project demonstrated how PostgreSQL can be used to analyse e-commerce transactions and uncover patterns in overall order value, product performance, customer behaviour, payment methods, and referral sources.

The additional analysis of shipped and delivered orders provided a more focused view of order value across different business dimensions.

Through this project, I strengthened my ability to use SQL for data exploration, aggregation, filtering, and extracting meaningful insights from transactional data.


