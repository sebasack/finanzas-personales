
/*
   ┌──────┬──────┐
   │ ┌────┴────┐ │
-- ├─┼ DISEÑO  ┼─┤
   │ └────┬────┘ │
   └──────┴──────┘

    ┌─────────────┐            ┌──────────────────────┐           ┌───────────┐
    │ medios_pago │            │ medios_pago_usuarios │           │ usuarios  │
    ├─────────────┤            ├──────────────────────┤           ├───────────┤
┌──>│ id          │<───────────│ id_medio_pago        │     ┌────>│ id        │<──┐
│   │ tipo        │            │ id_usuario           │─────┘     │ nombre    │   │
│   │ descripcion │            ╰──────────────────────╯           │ user_id   │   │
│   │ saldo       │                                               │ nivel     │   │
│   │ dia_cierre  │                                               │ estado    │   │
│   │ dia_pago    │                                               └───────────┘   │
│   │ estado      │                                                               │
│   └─────────────┘                                                               │
│                              ┌─────────────────┐                                │
│                              │ operaciones     │                                │
│                              ├─────────────────┤                                │
│                              │ id              │                                │
│                              │ id_usuario      │────────────────────────────────┘
└──────────────────────────────│ id_medio_pago   │
                               │ id_subcategoria │────┐
                               │ fecha           │    │
                               │ importe         │    │
                               │ comentario      │    │
                               ╰─────────────────╯    │
                                                      │
    ┌─────────────┐            ┌───────────────┐      │
    │ categorias  │            │ subcategorias │      │
    ├─────────────┤            ├───────────────┤      │
    │ id          │<─────┐     │ id            │<─────┘
    │ descripcion │      ╰─────│ id_categoria  │
    │ tipo        │            │ descripcion   │
    ╰─────────────╯            │ estado        │
                               ╰───────────────╯


*/





-- Crear una tabla para almacenar los usuarios
CREATE TABLE IF NOT EXISTS usuarios (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre TEXT NOT NULL,
    user_id INTEGER,                    -- id de usuario de telegram
    nivel INTEGER NOT NULL DEFAULT 1,   -- 0=admin, 1=usuario
    activo INTEGER NOT NULL DEFAULT 1 CHECK (activo IN (0, 1))
);


-- Crear una tabla para almacenar las medios de pago
CREATE TABLE IF NOT EXISTS medios_pago (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    tipo INTEGER NOT NULL DEFAULT 1,     -- 0=efectivo, 1=debito, 2=credito
    descripcion TEXT NOT NULL,
    saldo REAL NOT NULL DEFAULT 0,
    dia_cierre INTEGER,
    dia_pago INTEGER,
    activo INTEGER NOT NULL DEFAULT 1 CHECK (activo IN (0, 1))
);


-- Crear una tabla para almacenar la relacion entre medios de pago y usuarios
CREATE TABLE IF NOT EXISTS medios_pago_usuarios (
    id_medio_pago INTEGER NOT NULL,
    id_usuario INTEGER NOT NULL,
    foreign key(id_medio_pago) references medios_pago(id),
    foreign key(id_usuario) references usuarios(id)
);


-- Crear una tabla de categorias
CREATE TABLE IF NOT EXISTS categorias (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    descripcion TEXT NOT NULL,
    tipo INTEGER NOT NULL DEFAULT 1       -- (0=ingreso,1=gasto, 2=transferencia, 3=inversiones)
);


-- Crear una tabla de subcategorias
CREATE TABLE IF NOT EXISTS subcategorias (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    descripcion TEXT NOT NULL,
    id_categoria INTEGER NOT NULL,
    activo INTEGER NOT NULL DEFAULT 1 CHECK (activo IN (0, 1)),
    foreign key(id_categoria) references categorias(id)
);


-- Crear una tabla para almacenar las operaciones
CREATE TABLE IF NOT EXISTS operaciones (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    id_usuario INTEGER NOT NULL,
    id_subcategoria INTEGER NOT NULL,
    id_medio_pago INTEGER NOT NULL,
    fecha  DATETIME DEFAULT CURRENT_TIMESTAMP, -- si es pago en cuotas el la fecha de pago de la cuota
    importe REAL NOT NULL,
    comentario TEXT,
    foreign key(id_usuario) references usuarios(id),
    foreign key(id_subcategoria) references subcategorias(id),
    foreign key(id_medio_pago) references medios_pago(id)
);