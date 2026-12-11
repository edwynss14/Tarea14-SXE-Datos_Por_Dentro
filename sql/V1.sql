CREATE OR REPLACE VIEW v_mejores_clientes AS
SELECT p.name, COUNT(m.id) AS total_facturas, SUM(m.amount_total) AS total_con_iva, SUM(m.amount_untaxed) AS total_sin_iva, CURRENT_DATE - MAX(m.invoice_date) AS ultimas_fact
FROM account_move m JOIN res_partner p ON p.id = m.partner_id
WHERE m.move_type = 'out_invoice'
GROUP BY p.id, p.name
HAVING COUNT(m.id) > 2;
SELECT * FROM v_mejores_clientes WHERE total_con_iva > 50000;	