SELECT p.name, p.commercial_company_name,  p.is_company,
COALESCE(c.name->>'es_ES', c.name->>'en_US')
FROM res_partner p JOIN res_partner e ON p.parent_id = e.id
JOIN res_country c ON e.country_id = c.id
WHERE p.is_company = FALSE
ORDER BY p.commercial_company_name

