import openpyxl

inv_file = openpyxl.load_workbook("inventory.xlsx")
product_list = inv_file["Sheet1"]

products_per_supplier = {}
total_value_per_supplier = {}
products_under_10_inv = {}

for product_row in range(2, product_list.max_row + 1):
    supplier_name = product_list.cell(product_row, 4).value
    inventory = product_list.cell(product_row, 2).value
    price = product_list.cell(product_row, 3).value
    product_num = product_list.cell(product_row, 1).value
    inventory_price = product_list.cell(product_row, 5)

    products_per_supplier[supplier_name] = products_per_supplier.get(supplier_name, 0) + 1
    total_value_per_supplier[supplier_name] = total_value_per_supplier.get(supplier_name, 0) + inventory * price

    if inventory < 10:
        products_under_10_inv[int(product_num)] = int(inventory)

    inventory_price.value = inventory * price

print("products per supplier:", products_per_supplier)
print("total inventory value per supplier:", total_value_per_supplier)
print("products with inventory under 10:", products_under_10_inv)

inv_file.save("inventory_with_total_value.xlsx")
