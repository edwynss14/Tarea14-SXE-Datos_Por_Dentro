SELECT p.name, COUNT(m.id) AS total_facturas, SUM(m.amount_total) AS total_con_iva, SUM(m.amount_untaxed) AS total_sin_iva, CURRENT_DATE - MAX(m.invoice_date) AS ultimas_fact
FROM account_move m JOIN res_partner p ON p.id = m.partner_id
WHERE m.move_type = 'out_invoice'
GROUP BY p.id, p.name
HAVING COUNT(m.id) > 2
ORDER BY total_con_iva DESC