CREATE TABLE clientes (
    id_cliente SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
	email VARCHAR(50) UNIQUE NOT NULL,
	mesa INTEGER REFERENCES mesas(id_mesa) ON UPDATE CASCADE
	pago INTEGER REFERENCES pagos(id_pago) ON UPDATE CASCADE
);

CREATE TABLE mesas (
    id_mesa SERIAL PRIMARY KEY,
    numero INT UNIQUE NOT NULL,
    comanda INTEGER REFERENCES comandas(id_comanda) ON UPDATE CASCADE
); 

CREATE TABLE categorias (
    id_categoria SERIAL PRIMARY KEY,
    nombre VARCHAR(100) UNIQUE NOT NULL,
	descripcion VARCHAR(100) NOT NULL,
);

CREATE TABLE productos (
    id_producto SERIAL PRIMARY KEY,
    nombre VARCHAR(120) NOT NULL,
    precio NUMERIC(10,2) NOT NULL,
    categoria INT NOT NULL REFERENCES categorias(id_categoria)
);

CREATE TABLE comandas (
    id_comanda SERIAL PRIMARY KEY,
    cliente INTEGER REFERENCES clientes(id_cliente) ON UPDATE CASCADE,
    mesa INTEGER REFERENCES mesas(id_mesa) ON UPDATE CASCADE,
    fecha DATE NOT NULL DEFAULT,
    total NUMERIC(10,2) NOT NULL
);

CREATE TABLE detalle_comandas (
    id_detalle SERIAL PRIMARY KEY,
    comanda INTEGER NOT NULL REFERENCES comandas(id_comanda) ON UPDATE CASCADE,
    producto INTEGER NOT NULL REFERENCES productos(id_producto) ON UPDATE CASCADE,
    cantidad INTEGER NOT NULL DEFAULT 1,
    precio_unitario NUMERIC(10,2) NOT NULL,
    subtotal NUMERIC(10,2) NOT NULL
);

CREATE TABLE pagos (
    id_pago SERIAL PRIMARY KEY,
    cliente INTEGER REFERENCES clientes(id_cliente) ON UPDATE CASCADE,
    comanda INTEGER REFERENCES comandas(id_comanda) ON UPDATE CASCADE,
    monto NUMERIC(10,2) NOT NULL,
    fecha DATE NOT NULL DEFAULT,
);

CREATE TABLE detalle_pagos (
    id_detalle_pago SERIAL PRIMARY KEY,
    pago INTEGER NOT NULL REFERENCES pagos(id_pago) ON UPDATE CASCADE,
    monto NUMERIC(10,2) NOT NULL,
    tipo VARCHAR(50) NOT NULL,
    referencia VARCHAR(100)
);
