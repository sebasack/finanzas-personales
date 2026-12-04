






-- Inserto usuario administrador

INSERT INTO usuarios ( nombre, user_id, nivel) VALUES
    ('Juan', 55555555,0),
    ('Maria', 0,1);

INSERT INTO medios_pago (tipo, descripcion) VALUES
    (0,'Efectivo'),
    (1,'Mercado pago'),
    (2,'VISA');

INSERT INTO medios_pago_usuarios (id_medio_pago, id_usuario) VALUES
    (1,1),
    (2,1),
    (3,1);

INSERT INTO categorias (descripcion, tipo) VALUES
    ('Ingresos',0),         --1
    ('Impuestos',1),        --2
    ('Supermercado',1),     --3
    ('Transferencias',2),    --4
    ('Inversiones',3);      --5

INSERT INTO subcategorias (descripcion, id_categoria)  VALUES
    ('Acreditacion sueldo',1),
    ('Municipal',2),
    ('Super Chino',3),
    ('Chango Mas',3),
    ('transferencia',4),
    ('bullmarket',5);


