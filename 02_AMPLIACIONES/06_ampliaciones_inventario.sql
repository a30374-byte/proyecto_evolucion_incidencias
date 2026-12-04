-- Ampliacion 2. Inventario y componentes

-- Vamos a crear la primera tabla de inventario, la de almacenes, ya que no tiene ninguna dependencia con otras tablas
CREATE TABLE ALMACENES (
  ID_Almacen NUMBER(8) PRIMARY KEY NOT NULL,
  Nombre VARCHAR(30) NOT NULL
);

-- Ahora creamos la tabla de Componentes
CREATE TABLE COMPONENTES (
    ID_Componente NUMBER(8) PRIMARY KEY NOT NULL,
    Nombre VARCHAR(30) NOT NULL,
    descripcion VARCHAR(100) NOT NULL,
    Precio_Referencia NUMBER(9) NOT NULL,
    ID_Categoria NUMBER(8) CONSTRAINT FK_ID_Categoria_Componente REFERENCES CATEGORIAS(ID_Categoria) NOT NULL,
    ID_Proovedor NUMBER(8) CONSTRAINT FK_ID_Proovedor_Componente REFERENCES PROOVEDORES_MANTENIMIENTO(ID_Proovedor) NOT NULL
);

-- Ahora crearemos la tabla de relacion entre componente y almacenes
CREATE TABLE ESTA_EN (
    ID_Componente NUMBER(8) CONSTRAINT FK_ID_Componente_Almacenado REFERENCES COMPONENTES(ID_Componente) NOT NULL,
    ID_Almacen NUMBER(8) CONSTRAINT FK_ID_Almacen_Componente REFERENCES ALMACENES(ID_Almacen) NOT NULL,
    Cantidad NUMBER(9) NOT NULL
);

-- Y por último la tabla para el movimiento de componentes
CREATE TABLE MOVIMIENTO_COMPONENTES (
    ID_Usuario NUMBER(8) CONSTRAINT FK_ID_Usuario_Moviliza REFERENCES USUARIOS(ID_Usuario) NOT NULL,
    ID_Componente NUMBER(8) CONSTRAINT FK_ID_Componente_Movilizado REFERENCES COMPONENTES(ID_Componente) NOT NULL,
    ID_Incidencia NUMBER(8) CONSTRAINT FK_ID_Incidencia_Movimiento REFERENCES INCIDENCIAS(ID_Incidencia),
    ID_Almacen NUMBER(8) CONSTRAINT FK_ID_Almacen_Movimiento REFERENCES ALMACENES(ID_Almacen) NOT NULL,
    Fecha_Hora TIMESTAMP NOT NULL,
    Tipo_Movimiento VARCHAR(15) NOT NULL,
    Cantidad NUMBER(9) NOT NULL,
    CONSTRAINT CK_Tipo_Movimiento CHECK(Tipo_Movimiento = 'Entrada' OR Tipo_Movimiento = 'Salida' OR Tipo_Movimiento = 'Ajuste')
);



