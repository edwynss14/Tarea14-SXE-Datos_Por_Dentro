SELECT p.id, p.name AS empresa
FROM res_partner p
WHERE p.is_company = TRUE
AND NOT EXISTS(SELECT 1 FROM account_move m
WHERE m.partner_id = p.id
AND m.move_type <> 'entry')
ORDER BY p.name