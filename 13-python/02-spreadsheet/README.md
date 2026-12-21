# Spreadsheet automation

`main.py` reads `inventory.xlsx` with openpyxl and for every row:

- counts products per supplier
- sums the inventory value per supplier (inventory * price)
- collects the products with inventory under 10
- writes the total value into column E

writes the result to `inventory_with_total_value.xlsx`.

```bash
pip install openpyxl
python main.py
```

example output:

```
products per supplier: {'AAA Company': 43, 'BBB Company': 17, 'CCC Company': 14}
total inventory value per supplier: {...}
products with inventory under 10: {25: 7, 30: 6, 74: 2}
```
