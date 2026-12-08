# E-Commerce Sales & Customer Analytics

## Project Overview
This project analyzes e-commerce sales and customer data using Python, SQL, and data visualization. It helps understand sales performance, customer purchasing behaviour, product performance, and revenue trends.

## Technologies Used
- Python
- SQL
- MySQL
- Pandas
- Matplotlib

## Database
The project uses a MySQL database named `ecommerce_db` with four tables:
- Customers
- Products
- Orders
- Order Items

## Key Analyses
- Total sales revenue and average order value
- Highest and lowest order values
- Highest-spending customer
- Best-selling product
- Revenue by product category
- Monthly sales trends
- Revenue by city
- Repeat customer analysis
- Cancelled order analysis

## Data Visualizations
The project generates three charts:
- Monthly Sales Revenue
- Revenue by Product Category
- Revenue by City

## Key Insights
- Total delivered sales revenue: ₹3,39,100
- Total delivered orders: 19
- Cancelled orders: 1
- Highest-spending customer: Kiran Gowda
- Best-selling product by quantity: Laptop
- Repeat customers identified: 4

## Project Structure
- `data/` – Project data
- `sql/` – Database schema and SQL queries
- `src/` – Python analysis scripts and generated charts
- `README.md` – Project documentation
- `requirements.txt` – Python dependencies

## How to Run
1. Create the MySQL database using the SQL files.
2. Install the required Python libraries using `pip install -r requirements.txt`.
3. Configure your MySQL connection details in the Python script.
4. Run `sales_analysis.py`.

## Project Objective
To demonstrate practical skills in SQL querying, Python-based data analysis, data handling with Pandas, and visualization using Matplotlib.