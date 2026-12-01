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