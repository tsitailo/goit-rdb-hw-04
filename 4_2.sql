SELECT COUNT(*) AS row_count
FROM order_details od
LEFT JOIN orders o
    ON od.order_id = o.id
LEFT JOIN customers c
    ON o.customer_id = c.id
LEFT JOIN employees e
    ON o.employee_id = e.employee_id
LEFT JOIN shippers s
    ON o.shipper_id = s.id
LEFT JOIN products p
    ON od.product_id = p.id
LEFT JOIN categories cat
    ON p.category_id = cat.id
LEFT JOIN suppliers sup
    ON p.supplier_id = sup.id;


#При заміні INNER JOIN на LEFT JOIN кількість рядків змінюється тому, що LEFT JOIN зберігає всі записи з лівої таблиці, навіть якщо у правій таблиці немає відповідника. У #такому випадку відсутні значення заповнюються NULL.

#RIGHT JOIN працює навпаки: він зберігає всі записи з правої таблиці. Якщо немає збігу в лівій таблиці, то її поля будуть NULL.

#INNER JOIN повертає тільки ті рядки, для яких є відповідники в обох таблицях, тому кількість рядків зазвичай менша.