-- Ampliacion 1. Contratos y proovedores

-- Vamos a crear la tabla Proovedores
CREATE TABLE PROOVEDORES_MANTENIMIENTO (
  ID_Proovedor NUMBER(8) PRIMARY KEY NOT NULL,
  Nombre_Comercial VARCHAR(30) NOT NULL,
  CIF VARCHAR(9) NOT NULL,
  Direccion VARCHAR(30) NOT NULL,
  Telefono NUMBER(9) NOT NULL,
  Email VARCHAR(30) NOT NULL,
  Persona_Contacto VARCHAR(30) NOT NULL
  );

-- Ahora creamos la tabla de Contrato
CREATE TABLE CONTRATOS (
  ID_Contrato NUMBER(8) PRIMARY KEY NOT NULL,
  Fecha_Inicio DATE NOT NULL,
  Fecha_Final DATE,
  Importe NUMBER(9) NOT NULL,
  Descripcion VARCHAR(100),
  Situacion VARCHAR(15) NOT NULL,
  ID_Proovedor NUMBER(8) CONSTRAINT FK_ID_Proovedor_Contratado REFERENCES PROOVEDORES_MANTENIMIENTO(ID_Proovedor) NOT NULL,
  CONSTRAINT CK_Situacion CHECK(Situacion = 'Pendiente' OR Situacion = 'Activo' OR Situacion = 'Finalizado' OR Situacion = 'Cancelado')
  );

-- Ahora creamos la de relaciones entre contrato, equipo e incidencia
CREATE TABLE EQUIPOS_CONTRATADOS (
  ID_Incidencia NUMBER(8) CONSTRAINT FK_ID_Incidencia_Contrato REFERENCES INCIDENCIAS(ID_Incidencia),
  ID_Equipo NUMBER(8) CONSTRAINT FK_ID_Equipo_Contrato REFERENCES EQUIPOS_INFORMATICOS(ID_Equipo),
  ID_Contrato NUMBER(8) CONSTRAINT FK_ID_Contrato_Firmado REFERENCES CONTRATOS(ID_Contrato)
  );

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
    ID_Proovedor NUMBER(8) CONSTRAINT FK_ID_Proovedor_Componente REFERENCES PROOVEDORES(ID_Proovedor) NOT NULL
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

-- Ampliación 3. Mantenimiento preventivo de equipos

-- Vamos a crear los mantenimientos preventivos primero, ya que no tienen ninguna dependencia
CREATE TABLE MANTENIMIENTOS_PREVENTIVOS (
    ID_Mantenimiento NUMBER(8) PRIMARY KEY NOT NULL,
    Nombre VARCHAR(30) NOT NULL,
    Descripcion VARCHAR(100) NOT NULL,
    Periocidad NUMBER(9) NOT NULL,
    Fecha_Creacion DATE NOT NULL
);

-- Ahora creamos las revisiones programadas
CREATE TABLE REVISIONES_PROGRAMADAS (
    ID_Revision NUMBER(8) PRIMARY KEY NOT NULL,
    ID_Equipo NUMBER(8) CONSTRAINT FK_ID_Equipo_Revisado REFERENCES EQUIPOS_INFORMATICOS(ID_Equipo) NOT NULL,
    ID_Mantenimiento NUMBER(8) CONSTRAINT FK_ID_Mantenimiento_Revision REFERENCES MANTENIMIENTOS_PREVENTIVOS(ID_Mantenimiento) NOT NULL,
    Fecha_Prevista DATE NOT NULL,
    Estado VARCHAR(15) NOT NULL,
    Fecha_Real DATE,
    ID_Tecnico NUMBER(8) CONSTRAINT FK_ID_Tecnico_Revisor REFERENCCES USUARIOS(ID_Usuario),
    ID_Incidencia NUMBER(8) CONSTRAINT FK_ID_Incidencia_Revision REFERENCES INCIDENCIAS(ID_Incidencia),
    CONSTRAINT CK_Estado_Revision CHECK(Estado = 'Pendiente' OR Estado = 'Realizada' OR Estado = 'Cancelada' OR Estado = 'Aplazada')
);

-- Ahora creamos la tabla de relación entre equipos y mantenimiento
CREATE TABLE EQUIPOS_MANTENIMIENTO (
    ID_Equipo NUMBER(8) CONSTRAINT FK_ID_Equipo_Mantenimiento REFERENCES EQUIPOS_INFORMATICOS(ID_Equipo) NOT NULL,
    ID_Mantenimiento NUMBER(8) CONSTRAINT FK_ID_Mantenimiento_Equipo REFERENCES MANTENIMIENTOS_PREVENTIVOS(ID_Mantenimiento) NOT NULL
);

-- Y por último la tabla de historial de revisiones
CREATE TABLE HISTORIAL_REVISIONES (
    ID_Revision NUMBER(8) CONSTRAINT FK_ID_Revision_Historial REFERENCES REVISIONES_PROGRAMADAS(ID_Revision) NOT NULL,
    ID_Tecnico NUMBER(8) CONSTRAINT FK_ID_Tecnico_Historial REFERENCES USUARIOS(ID_Usuario) NOT NULL,
    Fecha_Hora TIMESTAMP NOT NULL
);