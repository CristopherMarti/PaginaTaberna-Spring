-- Insertar Administrador de prueba
INSERT INTO administrador (adm_dni, adm_nombre, adm_apellido, adm_correo, adm_contrasena)
VALUES ('12345678', 'Admin', 'Sistema', 'admin@taberna.com', 'admin123')
    ON CONFLICT DO NOTHING;

-- Insertar Tipos de Producto
INSERT INTO tipo_producto (tip_nombre, tip_descripcion)
VALUES ('Licores', 'Bebidas alcohólicas destiladas de alta graduación')
    ON CONFLICT DO NOTHING;

INSERT INTO tipo_producto (tip_nombre, tip_descripcion)
VALUES ('Cócteles', 'Mezclas preparadas de bebidas')
    ON CONFLICT DO NOTHING;

INSERT INTO tipo_producto (tip_nombre, tip_descripcion)
VALUES ('Gaseosas', 'Bebidas carbonatadas sin alcohol')
    ON CONFLICT DO NOTHING;

-- Insertar Productos de prueba
INSERT INTO producto (pro_nombre, pro_precio, pro_descripcion, tip_id)
VALUES ('Pisco Quebranta', 45.00, 'Pisco peruano premium', 1)
    ON CONFLICT DO NOTHING;

INSERT INTO producto (pro_nombre, pro_precio, pro_descripcion, tip_id)
VALUES ('Coca Cola', 3.50, 'Gaseosa 500ml', 3)
    ON CONFLICT DO NOTHING;

INSERT INTO producto (pro_nombre, pro_precio, pro_descripcion, tip_id)
VALUES ('Pisco Sour', 28.00, 'Cóctel tradicional peruano', 2)
    ON CONFLICT DO NOTHING;