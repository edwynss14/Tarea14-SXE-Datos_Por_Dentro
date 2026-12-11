CREATE TABLE visitas_comerciales(
    id SERIAL PRIMARY KEY,
    cliente_id INTEGER REFERENCES res_partner(id),
    fecha DATE,
    resumen VARCHAR(200),
    pedido_conseguido BOOLEAN DEFAULT FALSE
);