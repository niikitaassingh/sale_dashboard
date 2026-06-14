# DAX Measures

## Instructions
Copy your measures from Power BI Desktop and add them below in this format:

### Measure Name
```dax
[Your DAX formula here]
```

**Description:** What this measure calculates

**Usage:** Where it's used in reports

---

## Example: Total Sales
```dax
Total Sales = SUMX(Sales, Sales[Quantity] * Sales[Price])
```

**Description:** Calculates total sales revenue across all transactions
**Usage:** Main KPI card, sales by region chart

---

