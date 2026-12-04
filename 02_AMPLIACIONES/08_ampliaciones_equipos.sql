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