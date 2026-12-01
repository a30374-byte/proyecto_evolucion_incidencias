-- Vamos a crear las tablas, empezando por las que no tienen dependencias.
-- Tabla de Departamentos
CREATE TABLE DEPARTAMENTOS (
  ID_Departamento NUMBER(8) PRIMARY KEY NOT NULL,
  Nombre VARCHAR(30) NOT NULL,
  Descripcion VARCHAR(100)
  );

-- Tabla de Usuarios
CREATE TABLE USUARIOS (
  ID_Usuario NUMBER(8) PRIMARY KEY NOT NULL,
  Nombre VARCHAR(30) NOT NULL,
  Apellidos VARCHAR(60) NOT NULL,
  Email VARCHAR(30) NOT NULL,
  Contrasenya VARCHAR(30) NOT NULL,
  Fecha_Alta DATE NOT NULL,
  ID_Departamento NUMBER(8) CONSTRAINT FK_ID_Departamento_Usuario REFERENCES DEPARTAMENTOS(ID_Departamento) NOT NULL,
  Estado_Usuario CHAR(2) NOT NULL
  );  

-- Tabla de Roles
CREATE TABLE ROLES (
  ID_Rol NUMBER(8) PRIMARY KEY NOT NULL,
  Nombre VARCHAR(30) NOT NULL,
  CONSTRAINT CK_Nombre_Rol CHECK(Nombre = 'Administrador' OR Nombre = 'Técnico' OR Nombre = 'Empleado')
  );

-- Tabla de Equipos
CREATE TABLE EQUIPOS_INFORMATICOS (
  ID_Equipo NUMBER(8) PRIMARY KEY NOT NULL,
  Codigo VARCHAR(15) NOT NULL,
  Descripcion VARCHAR(30) NOT NULL,
  Tipo_Equipo VARCHAR(30) NOT NULL,
  Marca VARCHAR(30) NOT NULL,
  Modelo VARCHAR(20) NOT NULL,
  Fecha_Adquisicion TIMESTAMP NOT NULL,
  ID_Departamento NUMBER(8) CONSTRAINT FK_ID_Equipo_Pertenece_A REFERENCES DEPARTAMENTOS(ID_Departamento) NOT NULL,
  Estado_Equipo CHAR(2) NOT NULL
  );

-- Tabla de Categorias
CREATE TABLE CATEGORIAS (
  ID_Categoria NUMBER(8) PRIMARY KEY NOT NULL,
  Nombre VARCHAR(20) NOT NULL
  CONSTRAINT CK_Nombre_Categoria CHECK(Nombre = 'Hardware' OR Nombre = 'Software' OR Nombre = 'Red y comunicaciones' OR Nombre = 'Impresoras' OR Nombre = 'Seguridad' OR Nombre = 'Otros')
  );
  
-- Tabla de Prioridades
CREATE TABLE PRIORIDADES (
  ID_Prioridad NUMBER(8) PRIMARY KEY NOT NULL,
  Nivel VARCHAR(10) NOT NULL
  CONSTRAINT CK_Nivel_Prioridad CHECK(Nivel = 'Baja' OR Nivel = 'Media' OR Nivel = 'Alta' OR Nivel = 'Crítica')
  );

-- Tabla de Estados
CREATE TABLE ESTADOS (
  ID_Estado NUMBER(8) PRIMARY KEY NOT NULL,
  Estado VARCHAR(10) NOT NULL,
  CONSTRAINT CK_Estado_Nombre CHECK(Estado = 'Pendiente' OR Estado = 'Asignada' OR Estado = 'En proceso' OR Estado = 'En espera' OR Estado = 'Resuelta' OR Estado = 'Cerrada')
  );

-- Tabla de Incidencias
CREATE TABLE INCIDENCIAS (
  ID_Incidencia NUMBER(8) PRIMARY KEY NOT NULL,
  Titulo VARCHAR(60) NOT NULL,
  Descripcion VARCHAR(100) NOT NULL,
  Fecha_Hora_Creacion TIMESTAMP NOT NULL,
  Fecha_Hora_Resolucion TIMESTAMP,
  Fecha_Registro TIMESTAMP NOT NULL,
  ID_Usuario NUMBER(8) CONSTRAINT FK_ID_Usuario_Incidencia REFERENCES USUARIOS(ID_Usuario) NOT NULL,
  ID_Estado NUMBER(8) CONSTRAINT FK_ID_Estado_Incidencia REFERENCES ESTADOS(ID_Estado) NOT NULL,
  ID_Prioridad NUMBER(8) CONSTRAINT FK_ID_Prioridad_Incidencia REFERENCES PRIORIDADES(ID_Prioridad) NOT NULL,
  ID_Categoria NUMBER(8) CONSTRAINT FK_ID_Categoria_Incidencia REFERENCES CATEGORIAS(ID_Categoria) NOT NULL,
  ID_Equipo NUMBER(8) CONSTRAINT FK_ID_Equipo_Incidencia REFERENCES EQUIPOS_INFORMATICOS(ID_Equipo)
  );

-- Ahora vamos a hacer las tablas que requieren de Incidencias
-- Tabla Tecnicos asignados
CREATE TABLE ASIGNA_TECNICO (
  ID_Usuario NUMBER(8) CONSTRAINT FK_ID_Tecnico_Asignado REFERENCES USUARIOS(ID_Usuario) NOT NULL,
  ID_Incidencia NUMBER(8) CONSTRAINT FK_ID_Incidencia_Asignada REFERENCES INCIDENCIAS(ID_Incidencia) NOT NULL,
  Fecha_Hora_Inicio TIMESTAMP NOT NULL,
  Fecha_Hora_Final TIMESTAMP
  );

-- Tabla Comentarios
CREATE TABLE COMENTA_EN (
  ID_Usuario NUMBER(8) CONSTRAINT FK_ID_Usuario_Comenta REFERENCES USUARIOS(ID_Usuario) NOT NULL,
  ID_Incidencia NUMBER(8) CONSTRAINT FK_ID_Incidencia_Comentada REFERENCES INCIDENCIAS(ID_Incidencia) NOT NULL,
  Fecha_Hora TIMESTAMP NOT NULL,
  Texto VARCHAR(100) NOT NULL
  );

-- Tabla Historial Cambios
CREATE TABLE HISTORIAL_CAMBIOS_ESTADOS (
  ID_Estado_Inicial NUMBER(8) CONSTRAINT FK_ID_Estado_Inicial REFERENCES ESTADOS(ID_Estado) NOT NULL,
  ID_Estado_Final NUMBER(8) CONSTRAINT FK_ID_Estado_Final REFERENCES ESTADOS(ID_Estado) NOT NULL,
  ID_Usuario NUMBER(8) CONSTRAINT FK_ID_Usuario_Estado REFERENCES USUARIOS(ID_Usuario) NOT NULL,
  ID_Incidencia NUMBER(8) CONSTRAINT FK_ID_Incidencia_Estado REFERENCES INCIDENCIAS(ID_Incidencia) NOT NULL,
  Fecha_Hora TIMESTAMP NOT NULL
  );

-- Vamos a crear una última tabla que nos faltaba
-- Tabla Archivos Adjuntos
CREATE TABLE ARCHIVOS_ADJUNTOS (
  ID_Archivo NUMBER(8) PRIMARY KEY NOT NULL,
  Nombre VARCHAR(30) NOT NULL,
  Ruta VARCHAR(50) NOT NULL,
  Tipo VARCHAR(10) NOT NULL,
  Tamanyo NUMBER(12) NOT NULL,
  Fecha_Hora TIMESTAMP NOT NULL
  );

-- Y ahora vamos a crear las últimas tablas de relaciones N:N

-- Tabla Archivos-Usuarios-Incidencia
CREATE TABLE ARCHIVOS_SE_ADJUNTAN_EN (
  ID_Incidencia NUMBER(8) CONSTRAINT FK_ID_Incidencia_Archivo REFERENCES INCIDENCIAS(ID_Incidencia) NOT NULL,
  ID_Usuario NUMBER(8) CONSTRAINT FK_ID_Usuario_Adjunta REFERENCES USUARIOS(ID_Usuario) NOT NULL,
  ID_Archivo NUMBER(8) CONSTRAINT FK_ID_Archivo_Adjuntado REFERENCES ARCHIVOS_ADJUNTOS(ID_Archivo) NOT NULL
  );

-- Tabla Rol-Usuario
CREATE TABLE ROLES_ASIGNADOS (
  ID_Usuario NUMBER(8) CONSTRAINT FK_ID_Usuario_Rol REFERENCES USUARIOS(ID_Usuario) NOT NULL,
  ID_Roles NUMBER(8) CONSTRAINT FK_ID_Rol_Asignado REFERENCES ROLES(ID_Rol) NOT NULL
  );

-- Tabla Incidencia-Usuario
CREATE TABLE TECNICO_ACTUA (
  ID_Usuario NUMBER(8) CONSTRAINT FK_ID_Tecnico_Actua REFERENCES USUARIOS(ID_Usuario) NOT NULL,
  ID_Incidencia NUMBER(8) CONSTRAINT FK_ID_Incidencia_Actuada REFERENCES INCIDENCIAS(ID_Incidencia) NOT NULL,
  Fecha_Hora TIMESTAMP NOT NULL,
  Descripcion VARCHAR(100)
  );
