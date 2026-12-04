# MEMORIA PROYECTO

## Verificación Prueba 1

### Crear Tablas
SQL> -- Vamos a crear las tablas, empezando por las que no tienen dependencias.
SQL> -- Tabla de Departamentos
SQL> CREATE TABLE DEPARTAMENTOS (
  2    ID_Departamento NUMBER(8) PRIMARY KEY NOT NULL,
  3    Nombre VARCHAR(30) NOT NULL,
  4    Descripcion VARCHAR(100)
  5    );

Tabla creada.

SQL>
SQL> -- Tabla de Usuarios
SQL> CREATE TABLE USUARIOS (
  2    ID_Usuario NUMBER(8) PRIMARY KEY NOT NULL,
  3    Nombre VARCHAR(30) NOT NULL,
  4    Apellidos VARCHAR(60) NOT NULL,
  5    Email VARCHAR(30) NOT NULL,
  6    Contrasenya VARCHAR(30) NOT NULL,
  7    Fecha_Alta DATE NOT NULL,
  8    ID_Departamento NUMBER(8) CONSTRAINT FK_ID_Departamento_Usuario REFERENCES DEPARTAMENTOS(ID_Departamento) NOT NULL,
  9    Estado_Usuario CHAR(2) NOT NULL
 10    );

Tabla creada.

SQL>
SQL> -- Tabla de Roles
SQL> CREATE TABLE ROLES (
  2    ID_Rol NUMBER(8) PRIMARY KEY NOT NULL,
  3    Nombre VARCHAR(30) NOT NULL,
  4    CONSTRAINT CK_Nombre_Rol CHECK(Nombre = 'Administrador' OR Nombre = 'Técnico' OR Nombre = 'Empleado')
  5    );

Tabla creada.

SQL>
SQL> -- Tabla de Equipos
SQL> CREATE TABLE EQUIPOS_INFORMATICOS (
  2    ID_Equipo NUMBER(8) PRIMARY KEY NOT NULL,
  3    Codigo VARCHAR(15) NOT NULL,
  4    Descripcion VARCHAR(30) NOT NULL,
  5    Tipo_Equipo VARCHAR(30) NOT NULL,
  6    Marca VARCHAR(30) NOT NULL,
  7    Modelo VARCHAR(20) NOT NULL,
  8    Fecha_Adquisicion TIMESTAMP NOT NULL,
  9    ID_Departamento NUMBER(8) CONSTRAINT FK_ID_Equipo_Pertenece_A REFERENCES DEPARTAMENTOS(ID_Departamento) NOT NULL,
 10    Estado_Equipo CHAR(2) NOT NULL
 11    );

Tabla creada.

SQL>
SQL> -- Tabla de Categorias
SQL> CREATE TABLE CATEGORIAS (
  2    ID_Categoria NUMBER(8) PRIMARY KEY NOT NULL,
  3    Nombre VARCHAR(20) NOT NULL
  4    CONSTRAINT CK_Nombre_Categoria CHECK(Nombre = 'Hardware' OR Nombre = 'Software' OR Nombre = 'Red y comunicaciones' OR Nombre = 'Impresoras' OR Nombre = 'Seguridad' OR Nombre = 'Otros')
  5    );

Tabla creada.

SQL>
SQL> -- Tabla de Prioridades
SQL> CREATE TABLE PRIORIDADES (
  2    ID_Prioridad NUMBER(8) PRIMARY KEY NOT NULL,
  3    Nivel VARCHAR(10) NOT NULL
  4    CONSTRAINT CK_Nivel_Prioridad CHECK(Nivel = 'Baja' OR Nivel = 'Media' OR Nivel = 'Alta' OR Nivel = 'Crítica')
  5    );

Tabla creada.

SQL>
SQL> -- Tabla de Estados
SQL> CREATE TABLE ESTADOS (
  2    ID_Estado NUMBER(8) PRIMARY KEY NOT NULL,
  3    Estado VARCHAR(10) NOT NULL,
  4    CONSTRAINT CK_Estado_Nombre CHECK(Estado = 'Pendiente' OR Estado = 'Asignada' OR Estado = 'En proceso' OR Estado = 'En espera' OR Estado = 'Resuelta' OR Estado = 'Cerrada')
  5    );

Tabla creada.

SQL>
SQL> -- Tabla de Incidencias
SQL> CREATE TABLE INCIDENCIAS (
  2    ID_Incidencia NUMBER(8) PRIMARY KEY NOT NULL,
  3    Titulo VARCHAR(60) NOT NULL,
  4    Descripcion VARCHAR(100) NOT NULL,
  5    Fecha_Hora_Creacion TIMESTAMP NOT NULL,
  6    Fecha_Hora_Resolucion TIMESTAMP,
  7    Fecha_Registro TIMESTAMP NOT NULL,
  8    ID_Usuario NUMBER(8) CONSTRAINT FK_ID_Usuario_Incidencia REFERENCES USUARIOS(ID_Usuario) NOT NULL,
  9    ID_Estado NUMBER(8) CONSTRAINT FK_ID_Estado_Incidencia REFERENCES ESTADOS(ID_Estado) NOT NULL,
 10    ID_Prioridad NUMBER(8) CONSTRAINT FK_ID_Prioridad_Incidencia REFERENCES PRIORIDADES(ID_Prioridad) NOT NULL,
 11    ID_Categoria NUMBER(8) CONSTRAINT FK_ID_Categoria_Incidencia REFERENCES CATEGORIAS(ID_Categoria) NOT NULL,
 12    ID_Equipo NUMBER(8) CONSTRAINT FK_ID_Equipo_Incidencia REFERENCES EQUIPOS_INFORMATICOS(ID_Equipo)
 13    );

Tabla creada.

SQL>
SQL> -- Ahora vamos a hacer las tablas que requieren de Incidencias
SQL> -- Tabla Tecnicos asignados
SQL> CREATE TABLE ASIGNA_TECNICO (
  2    ID_Usuario NUMBER(8) CONSTRAINT FK_ID_Tecnico_Asignado REFERENCES USUARIOS(ID_Usuario) NOT NULL,
  3    ID_Incidencia NUMBER(8) CONSTRAINT FK_ID_Incidencia_Asignada REFERENCES INCIDENCIAS(ID_Incidencia) NOT NULL,
  4    Fecha_Hora_Inicio TIMESTAMP NOT NULL,
  5    Fecha_Hora_Final TIMESTAMP
  6    );

Tabla creada.

SQL>
SQL> -- Tabla Comentarios
SQL> CREATE TABLE COMENTA_EN (
  2    ID_Usuario NUMBER(8) CONSTRAINT FK_ID_Usuario_Comenta REFERENCES USUARIOS(ID_Usuario) NOT NULL,
  3    ID_Incidencia NUMBER(8) CONSTRAINT FK_ID_Incidencia_Comentada REFERENCES INCIDENCIAS(ID_Incidencia) NOT NULL,
  4    Fecha_Hora TIMESTAMP NOT NULL,
  5    Texto VARCHAR(100) NOT NULL
  6    );

Tabla creada.

SQL>
SQL> -- Tabla Historial Cambios
SQL> CREATE TABLE HISTORIAL_CAMBIOS_ESTADOS (
  2    ID_Estado_Inicial NUMBER(8) CONSTRAINT FK_ID_Estado_Inicial REFERENCES ESTADOS(ID_Estado) NOT NULL,
  3    ID_Estado_Final NUMBER(8) CONSTRAINT FK_ID_Estado_Final REFERENCES ESTADOS(ID_Estado) NOT NULL,
  4    ID_Usuario NUMBER(8) CONSTRAINT FK_ID_Usuario_Estado REFERENCES USUARIOS(ID_Usuario) NOT NULL,
  5    ID_Incidencia NUMBER(8) CONSTRAINT FK_ID_Incidencia_Estado REFERENCES INCIDENCIAS(ID_Incidencia) NOT NULL,
  6    Fecha_Hora TIMESTAMP NOT NULL
  7    );

Tabla creada.

SQL>
SQL> -- Vamos a crear una última tabla que nos faltaba
SQL> -- Tabla Archivos Adjuntos
SQL> CREATE TABLE ARCHIVOS_ADJUNTOS (
  2    ID_Archivo NUMBER(8) PRIMARY KEY NOT NULL,
  3    Nombre VARCHAR(30) NOT NULL,
  4    Ruta VARCHAR(50) NOT NULL,
  5    Tipo VARCHAR(10) NOT NULL,
  6    Tamanyo NUMBER(12) NOT NULL,
  7    Fecha_Hora TIMESTAMP NOT NULL
  8    );

Tabla creada.

SQL>
SQL> -- Y ahora vamos a crear las últimas tablas de relaciones N:N
SQL>
SQL> -- Tabla Archivos-Usuarios-Incidencia
SQL> CREATE TABLE ARCHIVOS_SE_ADJUNTAN_EN (
  2    ID_Incidencia NUMBER(8) CONSTRAINT FK_ID_Incidencia_Archivo REFERENCES INCIDENCIAS(ID_Incidencia) NOT NULL,
  3    ID_Usuario NUMBER(8) CONSTRAINT FK_ID_Usuario_Adjunta REFERENCES USUARIOS(ID_Usuario) NOT NULL,
  4    ID_Archivo NUMBER(8) CONSTRAINT FK_ID_Archivo_Adjuntado REFERENCES ARCHIVOS_ADJUNTOS(ID_Archivo) NOT NULL
  5    );

Tabla creada.

SQL>
SQL> -- Tabla Rol-Usuario
SQL> CREATE TABLE ROLES_ASIGNADOS (
  2    ID_Usuario NUMBER(8) CONSTRAINT FK_ID_Usuario_Rol REFERENCES USUARIOS(ID_Usuario) NOT NULL,
  3    ID_Roles NUMBER(8) CONSTRAINT FK_ID_Rol_Asignado REFERENCES ROLES(ID_Rol) NOT NULL
  4    );

Tabla creada.

SQL>
SQL> -- Tabla Incidencia-Usuario
SQL> CREATE TABLE TECNICO_ACTUA (
  2    ID_Usuario NUMBER(8) CONSTRAINT FK_ID_Tecnico_Actua REFERENCES USUARIOS(ID_Usuario) NOT NULL,
  3    ID_Incidencia NUMBER(8) CONSTRAINT FK_ID_Incidencia_Actuada REFERENCES INCIDENCIAS(ID_Incidencia) NOT NULL,
  4    Fecha_Hora TIMESTAMP NOT NULL,
  5    Descripcion VARCHAR(100)
  6    );

Tabla creada.

## Insertado de Datos

SQL> -- Introducimos los tipos de Departamentos con valores 'dummy' en descripcion
SQL> INSERT INTO DEPARTAMENTOS VALUES (1, 'Administración', 'El veloz murciélago hindú comía feliz cardillo y kiwi');

1 fila creada.

SQL> INSERT INTO DEPARTAMENTOS VALUES (2, 'Informática', 'El veloz murciélago hindú comía feliz cardillo y kiwi');

1 fila creada.

SQL> INSERT INTO DEPARTAMENTOS VALUES (3, 'Comercial', 'El veloz murciélago hindú comía feliz cardillo y kiwi');

1 fila creada.

SQL>
SQL> -- Introducimos los roles
SQL> INSERT INTO ROLES VALUES (1, 'Administrador');

1 fila creada.

SQL> INSERT INTO ROLES VALUES (2, 'Técnico');

1 fila creada.

SQL> INSERT INTO ROLES VALUES (3, 'Empleado');

1 fila creada.

SQL>
SQL> -- Introducimos los datos a Usuarios con valores 'dummy' en contraseña, fecha_alta y estado_usuario
SQL> INSERT INTO USUARIOS VALUES (1, 'Laura', 'Martín Pérez', 'laura@empresa.com', 1234, '01-01-2001', 1, 1);

1 fila creada.

SQL> INSERT INTO USUARIOS VALUES (2, 'Carlos', 'Gómez Ruiz', 'carlos@empresa.com', 1234, '01-01-2001', 2, 1);

1 fila creada.

SQL> INSERT INTO USUARIOS VALUES (3, 'Ana', 'López Sánchez', 'ana@empresa.com', 1234, '01-01-2001', 2, 1);

1 fila creada.

SQL> INSERT INTO USUARIOS VALUES (4, 'David', 'Fernández Gil', 'david@empresa.com', 1234, '01-01-2001', 2, 1);

1 fila creada.

SQL> INSERT INTO USUARIOS VALUES (5, 'Marta', 'Torres Díaz', 'marta@empresa.com', 1234, '01-01-2001', 1, 1);

1 fila creada.

SQL> INSERT INTO USUARIOS VALUES (6, 'Javier', 'Romero Sanz', 'javier@empresa.com', 1234, '01-01-2001', 3, 1);

1 fila creada.

SQL>
SQL> -- Introducimos la relación usuarios-roles
SQL> INSERT INTO ROLES_ASIGNADOS VALUES (1, 1);

1 fila creada.

SQL> INSERT INTO ROLES_ASIGNADOS VALUES (2, 2);

1 fila creada.

SQL> INSERT INTO ROLES_ASIGNADOS VALUES (3, 2);

1 fila creada.

SQL> INSERT INTO ROLES_ASIGNADOS VALUES (4, 2);

1 fila creada.

SQL> INSERT INTO ROLES_ASIGNADOS VALUES (5, 3);

1 fila creada.

SQL> INSERT INTO ROLES_ASIGNADOS VALUES (6, 3);

1 fila creada.

SQL>
SQL> -- Introducimos las categorías
SQL> INSERT INTO CATEGORIAS VALUES (1, 'Hardware');

1 fila creada.

SQL> INSERT INTO CATEGORIAS VALUES (2, 'Software');

1 fila creada.

SQL> INSERT INTO CATEGORIAS VALUES (3, 'Red y comunicaciones');

1 fila creada.

SQL> INSERT INTO CATEGORIAS VALUES (4, 'Impresoras');

1 fila creada.

SQL> INSERT INTO CATEGORIAS VALUES (5, 'Seguridad');

1 fila creada.

SQL> INSERT INTO CATEGORIAS VALUES (6, 'Otros');

1 fila creada.

SQL>
SQL> -- Introducimos las prioridades
SQL> INSERT INTO PRIORIDADES VALUES (1, 'Baja');

1 fila creada.

SQL> INSERT INTO PRIORIDADES VALUES (2, 'Media');

1 fila creada.

SQL> INSERT INTO PRIORIDADES VALUES (3, 'Alta');

1 fila creada.

SQL> INSERT INTO PRIORIDADES VALUES (4, 'Crítica');

1 fila creada.

SQL>
SQL> -- Introducimos los estados
SQL> INSERT INTO ESTADOS VALUES (1, 'Pendiente');

1 fila creada.

SQL> INSERT INTO ESTADOS VALUES (2, 'Asignada');

1 fila creada.

SQL> INSERT INTO ESTADOS VALUES (3, 'En proceso');

1 fila creada.

SQL> INSERT INTO ESTADOS VALUES (4, 'En espera');

1 fila creada.

SQL> INSERT INTO ESTADOS VALUES (5, 'Resuelta');

1 fila creada.

SQL> INSERT INTO ESTADOS VALUES (6, 'Cerrada');

1 fila creada.

SQL>
SQL> -- Introducimos los equipos informáticos con valores 'dummy' en tipo_equipo, marca, modelo, fecha y estado
SQL> INSERT INTO EQUIPOS_INFORMATICOS VALUES (1, 'PC-ADM-01', 'Ordenador de administración 1', 'Foo', 'Foo', 'Foo', '01-01-2001 00:00:00', 1, 1);

1 fila creada.

SQL> INSERT INTO EQUIPOS_INFORMATICOS VALUES (2, 'PC-ADM-02', 'Ordenador de administración 2', 'Foo', 'Foo', 'Foo', '01-01-2001 00:00:00', 1, 1);

1 fila creada.

SQL> INSERT INTO EQUIPOS_INFORMATICOS VALUES (3, 'PC-INF-01', 'Ordenador técnico 1', 'Foo', 'Foo', 'Foo', '01-01-2001 00:00:00', 2, 1);

1 fila creada.

SQL> INSERT INTO EQUIPOS_INFORMATICOS VALUES (4, 'PC-INF-02', 'Ordenador técnico 2', 'Foo', 'Foo', 'Foo', '01-01-2001 00:00:00', 2, 1);

1 fila creada.

SQL> INSERT INTO EQUIPOS_INFORMATICOS VALUES (5, 'PC-INF-03', 'Ordenador técnico 3', 'Foo', 'Foo', 'Foo', '01-01-2001 00:00:00', 2, 1);

1 fila creada.

SQL> INSERT INTO EQUIPOS_INFORMATICOS VALUES (6, 'PC-COM-01', 'Ordenador comercial 1', 'Foo', 'Foo', 'Foo', '01-01-2001 00:00:00', 3, 1);

1 fila creada.

SQL> INSERT INTO EQUIPOS_INFORMATICOS VALUES (7, 'IMP-ADM-01', 'Impresora de administración', 'Foo', 'Foo', 'Foo', '01-01-2001 00:00:00', 1, 1);

1 fila creada.

SQL> INSERT INTO EQUIPOS_INFORMATICOS VALUES (8, 'SW-RED-01', 'Switch principal', 'Foo', 'Foo', 'Foo', '01-01-2001 00:00:00', 2, 1);

1 fila creada.

SQL>
SQL> -- Introducimos las incidencias iniciales con valores 'dummy' en descripcion, fecha_hora_creacion y fecha_registro
SQL> INSERT INTO INCIDENCIAS VALUES (1, 'Ordenador no arranca', 'El veloz murciélago hindú comía feliz cardillo y kiwi', '01-01-2001 00:00:00', '', '01-01-2001 00:00:00', 5, 2, 3, 1, 1);

1 fila creada.

SQL> INSERT INTO INCIDENCIAS VALUES (2, 'Problemas con conexión a Internet', 'El veloz murciélago hindú comía feliz cardillo y kiwi', '01-01-2001 00:00:00', '', '01-01-2001 00:00:00', 6, 3, 4, 3, 6);

1 fila creada.

SQL> INSERT INTO INCIDENCIAS VALUES (3, 'No funciona la impresora', 'El veloz murciélago hindú comía feliz cardillo y kiwi', '01-01-2001 00:00:00', '', '01-01-2001 00:00:00', 5, 1, 2, 4, 7);

1 fila creada.

SQL> INSERT INTO INCIDENCIAS VALUES (4, 'Error al iniciar aplicación', 'El veloz murciélago hindú comía feliz cardillo y kiwi', '01-01-2001 00:00:00', '', '01-01-2001 00:00:00', 1, 3, 2, 2, 2);

1 fila creada.

SQL> INSERT INTO INCIDENCIAS VALUES (5, 'Equipo demasiado lento', 'El veloz murciélago hindú comía feliz cardillo y kiwi', '01-01-2001 00:00:00', '', '01-01-2001 00:00:00', 6, 5, 2, 1, 6);

1 fila creada.

SQL> INSERT INTO INCIDENCIAS VALUES (6, 'Sospecha de malware', 'El veloz murciélago hindú comía feliz cardillo y kiwi', '01-01-2001 00:00:00', '', '01-01-2001 00:00:00', 5, 2, 4, 5, 1);

1 fila creada.

SQL> INSERT INTO INCIDENCIAS VALUES (7, 'Problemas de acceso a carpeta compartida', 'El veloz murciélago hindú comía feliz cardillo y kiwi', '01-01-2001 00:00:00', '', '01-01-2001 00:00:00', 6, 1, 2, 3, 6);

1 fila creada.

SQL> INSERT INTO INCIDENCIAS VALUES (8, 'Pantalla azul al arrancar', 'El veloz murciélago hindú comía feliz cardillo y kiwi', '01-01-2001 00:00:00', '', '01-01-2001 00:00:00', 1, 3, 3, 1, 2);

1 fila creada.

SQL> INSERT INTO INCIDENCIAS VALUES (9, 'Actualización de software fallida', 'El veloz murciélago hindú comía feliz cardillo y kiwi', '01-01-2001 00:00:00', '', '01-01-2001 00:00:00', 5, 5, 2, 2, 1);

1 fila creada.

SQL> INSERT INTO INCIDENCIAS VALUES (10, 'Teclado defectuoso', 'El veloz murciélago hindú comía feliz cardillo y kiwi', '01-01-2001 00:00:00', '', '01-01-2001 00:00:00', 6, 1, 1, 1, 6);

1 fila creada.

SQL> INSERT INTO INCIDENCIAS VALUES (11, 'Fallo de conexión de red', 'El veloz murciélago hindú comía feliz cardillo y kiwi', '01-01-2001 00:00:00', '', '01-01-2001 00:00:00', 1, 3, 3, 3, 3);

1 fila creada.

SQL> INSERT INTO INCIDENCIAS VALUES (12, 'Instalación de programa', 'El veloz murciélago hindú comía feliz cardillo y kiwi', '01-01-2001 00:00:00', '', '01-01-2001 00:00:00', 5, 2, 2, 1, 6);

1 fila creada.

### Ampliación 1

SQL> -- Ampliacion 1. Contratos y proovedores
SQL>
SQL> -- Vamos a crear la tabla Proovedores
SQL> CREATE TABLE PROOVEDORES_MANTENIMIENTO (
  2    ID_Proovedor NUMBER(8) PRIMARY KEY NOT NULL,
  3    Nombre_Comercial VARCHAR(30) NOT NULL,
  4    CIF VARCHAR(9) NOT NULL,
  5    Direccion VARCHAR(30) NOT NULL,
  6    Telefono NUMBER(9) NOT NULL,
  7    Email VARCHAR(30) NOT NULL,
  8    Persona_Contacto VARCHAR(30) NOT NULL
  9    );

Tabla creada.

SQL>
SQL> -- Ahora creamos la tabla de Contrato
SQL> CREATE TABLE CONTRATOS (
  2    ID_Contrato NUMBER(8) PRIMARY KEY NOT NULL,
  3    Fecha_Inicio DATE NOT NULL,
  4    Fecha_Final DATE,
  5    Importe NUMBER(9) NOT NULL,
  6    Descripcion VARCHAR(100),
  7    Situacion VARCHAR(15) NOT NULL,
  8    ID_Proovedor NUMBER(8) CONSTRAINT FK_ID_Proovedor_Contratado REFERENCES PROOVEDORES_MANTENIMIENTO(ID_Proovedor) NOT NULL,
  9    CONSTRAINT CK_Situacion CHECK(Situacion = 'Pendiente' OR Situacion = 'Activo' OR Situacion = 'Finalizado' OR Situacion = 'Cancelado')
 10    );

Tabla creada.

SQL>
SQL> -- Ahora creamos la de relaciones entre contrato, equipo e incidencia
SQL> CREATE TABLE EQUIPOS_CONTRATADOS (
  2    ID_Incidencia NUMBER(8) CONSTRAINT FK_ID_Incidencia_Contrato REFERENCES INCIDENCIAS(ID_Incidencia),
  3    ID_Equipo NUMBER(8) CONSTRAINT FK_ID_Equipo_Contrato REFERENCES EQUIPOS_INFORMATICOS(ID_Equipo),
  4    ID_Contrato NUMBER(8) CONSTRAINT FK_ID_Contrato_Firmado REFERENCES CONTRATOS(ID_Contrato)
  5    );

Tabla creada.

### Ampliación 2
SQL> -- Ampliacion 2. Inventario y componentes
SQL>
SQL> -- Vamos a crear la primera tabla de inventario, la de almacenes, ya que no tiene ninguna dependencia con otras tablas
SQL> CREATE TABLE ALMACENES (
  2    ID_Almacen NUMBER(8) PRIMARY KEY NOT NULL,
  3    Nombre VARCHAR(30) NOT NULL
  4  );

Tabla creada.

SQL>
SQL> -- Ahora creamos la tabla de Componentes
SQL> CREATE TABLE COMPONENTES (
  2      ID_Componente NUMBER(8) PRIMARY KEY NOT NULL,
  3      Nombre VARCHAR(30) NOT NULL,
  4      descripcion VARCHAR(100) NOT NULL,
  5      Precio_Referencia NUMBER(9) NOT NULL,
  6      ID_Categoria NUMBER(8) CONSTRAINT FK_ID_Categoria_Componente REFERENCES CATEGORIAS(ID_Categoria) NOT NULL,
  7      ID_Proovedor NUMBER(8) CONSTRAINT FK_ID_Proovedor_Componente REFERENCES PROOVEDORES_MANTENIMIENTO(ID_Proovedor) NOT NULL
  8  );

Tabla creada.

SQL>
SQL> -- Ahora crearemos la tabla de relacion entre componente y almacenes
SQL> CREATE TABLE ESTA_EN (
  2      ID_Componente NUMBER(8) CONSTRAINT FK_ID_Componente_Almacenado REFERENCES COMPONENTES(ID_Componente) NOT NULL,
  3      ID_Almacen NUMBER(8) CONSTRAINT FK_ID_Almacen_Componente REFERENCES ALMACENES(ID_Almacen) NOT NULL,
  4      Cantidad NUMBER(9) NOT NULL
  5  );

Tabla creada.

SQL>
SQL> -- Y por último la tabla para el movimiento de componentes
SQL> CREATE TABLE MOVIMIENTO_COMPONENTES (
  2      ID_Usuario NUMBER(8) CONSTRAINT FK_ID_Usuario_Moviliza REFERENCES USUARIOS(ID_Usuario) NOT NULL,
  3      ID_Componente NUMBER(8) CONSTRAINT FK_ID_Componente_Movilizado REFERENCES COMPONENTES(ID_Componente) NOT NULL,
  4      ID_Incidencia NUMBER(8) CONSTRAINT FK_ID_Incidencia_Movimiento REFERENCES INCIDENCIAS(ID_Incidencia),
  5      ID_Almacen NUMBER(8) CONSTRAINT FK_ID_Almacen_Movimiento REFERENCES ALMACENES(ID_Almacen) NOT NULL,
  6      Fecha_Hora TIMESTAMP NOT NULL,
  7      Tipo_Movimiento VARCHAR(15) NOT NULL,
  8      Cantidad NUMBER(9) NOT NULL,
  9      CONSTRAINT CK_Tipo_Movimiento CHECK(Tipo_Movimiento = 'Entrada' OR Tipo_Movimiento = 'Salida' OR Tipo_Movimiento = 'Ajuste')
 10  );

Tabla creada.

### Ampliación 3
SQL> -- Ampliación 3. Mantenimiento preventivo de equipos
SQL>
SQL> -- Vamos a crear los mantenimientos preventivos primero, ya que no tienen ninguna dependencia
SQL> CREATE TABLE MANTENIMIENTOS_PREVENTIVOS (
  2      ID_Mantenimiento NUMBER(8) PRIMARY KEY NOT NULL,
  3      Nombre VARCHAR(30) NOT NULL,
  4      Descripcion VARCHAR(100) NOT NULL,
  5      Periocidad NUMBER(9) NOT NULL,
  6      Fecha_Creacion DATE NOT NULL
  7  );

Tabla creada.

SQL>
SQL> -- Ahora creamos las revisiones programadas
SQL> CREATE TABLE REVISIONES_PROGRAMADAS (
  2      ID_Revision NUMBER(8) PRIMARY KEY NOT NULL,
  3      ID_Equipo NUMBER(8) CONSTRAINT FK_ID_Equipo_Revisado REFERENCES EQUIPOS_INFORMATICOS(ID_Equipo) NOT NULL,
  4      ID_Mantenimiento NUMBER(8) CONSTRAINT FK_ID_Mantenimiento_Revision REFERENCES MANTENIMIENTOS_PREVENTIVOS(ID_Mantenimiento) NOT NULL,
  5      Fecha_Prevista DATE NOT NULL,
  6      Estado VARCHAR(15) NOT NULL,
  7      Fecha_Real DATE,
  8      ID_Tecnico NUMBER(8) CONSTRAINT FK_ID_Tecnico_Revisor REFERENCES USUARIOS(ID_Usuario),
  9      ID_Incidencia NUMBER(8) CONSTRAINT FK_ID_Incidencia_Revision REFERENCES INCIDENCIAS(ID_Incidencia),
 10      CONSTRAINT CK_Estado_Revision CHECK(Estado = 'Pendiente' OR Estado = 'Realizada' OR Estado = 'Cancelada' OR Estado = 'Aplazada')
 11  );

Tabla creada.

SQL>
SQL> -- Ahora creamos la tabla de relación entre equipos y mantenimiento
SQL> CREATE TABLE EQUIPOS_MANTENIMIENTO (
  2      ID_Equipo NUMBER(8) CONSTRAINT FK_ID_Equipo_Mantenimiento REFERENCES EQUIPOS_INFORMATICOS(ID_Equipo) NOT NULL,
  3      ID_Mantenimiento NUMBER(8) CONSTRAINT FK_ID_Mantenimiento_Equipo REFERENCES MANTENIMIENTOS_PREVENTIVOS(ID_Mantenimiento) NOT NULL
  4  );

Tabla creada.

SQL>
SQL> -- Y por último la tabla de historial de revisiones
SQL> CREATE TABLE HISTORIAL_REVISIONES (
  2      ID_Revision NUMBER(8) CONSTRAINT FK_ID_Revision_Historial REFERENCES REVISIONES_PROGRAMADAS(ID_Revision) NOT NULL,
  3      ID_Tecnico NUMBER(8) CONSTRAINT FK_ID_Tecnico_Historial REFERENCES USUARIOS(ID_Usuario) NOT NULL,
  4      Fecha_Hora TIMESTAMP NOT NULL
  5  );

## Verificación Prueba 2
> Debido a complicaciones con el uso de SQL Plus en mi ordenador personal, no puedo adjuntar pruebas de que la BBDD funciona hasta que llegue a clase.

