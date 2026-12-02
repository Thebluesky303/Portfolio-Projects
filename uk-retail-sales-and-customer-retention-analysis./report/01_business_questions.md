# Business Questions — UK Retail Sales & Customer Retention Analysis

## Project objective
Analyse historical transactions from a UK-based online retailer to understand sales performance, customer purchasing behaviour, customer retention, and the impact of cancellations and returns. Use the findings to suggest practical business improvements.

## Main business question
**How can the retailer better understand its sales and customers to identify opportunities to improve revenue and repeat purchasing?**

## Business questions

### 1. Sales performance
**How does sales performance change over time?**
- Analyse monthly sales revenue, number of orders, and average order value.
- Identify stronger and weaker sales periods.

### 2. Product performance
**Which products contribute the most to sales?**
- Rank products by sales revenue and units sold.
- Identify products with low or high sales contribution.

### 3. Geographical performance
**Which countries generate the most sales?**
- Compare revenue and order counts by country.
- Compare UK sales with sales from other countries.

### 4. Repeat purchasing
**What proportion of identifiable customers make more than one purchase?**
- Calculate unique customers, repeat-purchase rate, and purchase frequency.
- Compare one-time and repeat customers.

### 5. Customer retention
**How does customer repeat purchasing change after a customer's first observed order?**
- Group customers by their first observed purchase month.
- Analyse monthly cohort retention and changes over time.

### 6. Customer value and segmentation
**Which customer groups contribute the most revenue?**
- Create Recency, Frequency, Monetary (RFM) customer segments.
- Compare customer counts and sales contribution across segments.

### 7. Cancellations and returns
**How do cancellations and negative-quantity transactions affect sales reporting?**
- Measure cancellation-related transaction counts and values.
- Identify products and periods with the highest negative-quantity activity.

## Important analysis rules
- An invoice may have multiple rows, so invoice lines must not be treated as separate orders.
- Check and remove verified overlapping records between the two source worksheets before analysis.
- Use identified customers only for retention and RFM analysis; records with missing Customer ID can still inform suitable sales metrics.
- Treat cancellation codes and negative quantities carefully; neither automatically proves the reason for a return.
- Clearly distinguish positive sales, cancellations/returns, and any calculated net figures.
- The dataset covers December 2009–December 2011 and ends partway through December 2011; account for incomplete months and cohort observation periods.
- The data does not support profit-margin calculations, marketing conversion analysis, or causal claims about why customers stop buying.
