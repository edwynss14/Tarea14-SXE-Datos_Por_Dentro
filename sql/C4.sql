SELECT default_code, list_price AS precio_de_venta,
COALESCE(name->>'es_ES', name->>'en_US')
FROM product_template
ORDER BY list_price DESC