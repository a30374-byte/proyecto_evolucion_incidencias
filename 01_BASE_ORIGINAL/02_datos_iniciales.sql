-- Introducimos los tipos de Departamentos con valores 'dummy' en descripcion
INSERT INTO DEPARTAMENTOS VALUES (1, 'Administración', 'El veloz murciélago hindú comía feliz cardillo y kiwi');
INSERT INTO DEPARTAMENTOS VALUES (2, 'Informática', 'El veloz murciélago hindú comía feliz cardillo y kiwi');
INSERT INTO DEPARTAMENTOS VALUES (3, 'Comercial', 'El veloz murciélago hindú comía feliz cardillo y kiwi');

-- Introducimos los roles
INSERT INTO ROLES VALUES (1, 'Administrador');
INSERT INTO ROLES VALUES (2, 'Técnico');
INSERT INTO ROLES VALUES (3, 'Empleado');

-- Introducimos los datos a Usuarios con valores 'dummy' en contraseña, fecha_alta y estado_usuario
INSERT INTO USUARIOS VALUES (1, 'Laura', 'Martín Pérez', 'laura@empresa.com', 1234, '01-01-2001', 1, 1);
INSERT INTO USUARIOS VALUES (2, 'Carlos', 'Gómez Ruiz', 'carlos@empresa.com', 1234, '01-01-2001', 2, 1);
INSERT INTO USUARIOS VALUES (3, 'Ana', 'López Sánchez', 'ana@empresa.com', 1234, '01-01-2001', 2, 1);
INSERT INTO USUARIOS VALUES (4, 'David', 'Fernández Gil', 'david@empresa.com', 1234, '01-01-2001', 2, 1);
INSERT INTO USUARIOS VALUES (5, 'Marta', 'Torres Díaz', 'marta@empresa.com', 1234, '01-01-2001', 1, 1);
INSERT INTO USUARIOS VALUES (6, 'Javier', 'Romero Sanz', 'javier@empresa.com', 1234, '01-01-2001', 3, 1);

-- Introducimos la relación usuarios-roles
INSERT INTO ROLES_ASIGNADOS VALUES (1, 1);
INSERT INTO ROLES_ASIGNADOS VALUES (2, 2);
INSERT INTO ROLES_ASIGNADOS VALUES (3, 2);
INSERT INTO ROLES_ASIGNADOS VALUES (4, 2);
INSERT INTO ROLES_ASIGNADOS VALUES (5, 3);
INSERT INTO ROLES_ASIGNADOS VALUES (6, 3);

-- Introducimos las categorías
INSERT INTO CATEGORIAS VALUES (1, 'Hardware');
INSERT INTO CATEGORIAS VALUES (2, 'Software');
INSERT INTO CATEGORIAS VALUES (3, 'Red y comunicaciones');
INSERT INTO CATEGORIAS VALUES (4, 'Impresoras');
INSERT INTO CATEGORIAS VALUES (5, 'Seguridad');
INSERT INTO CATEGORIAS VALUES (6, 'Otros');

-- Introducimos las prioridades
INSERT INTO PRIORIDADES VALUES (1, 'Baja');
INSERT INTO PRIORIDADES VALUES (2, 'Media');
INSERT INTO PRIORIDADES VALUES (3, 'Alta');
INSERT INTO PRIORIDADES VALUES (4, 'Crítica');

-- Introducimos los estados
INSERT INTO ESTADOS VALUES (1, 'Pendiente');
INSERT INTO ESTADOS VALUES (2, 'Asignada');
INSERT INTO ESTADOS VALUES (3, 'En proceso');
INSERT INTO ESTADOS VALUES (4, 'En espera');
INSERT INTO ESTADOS VALUES (5, 'Resuelta');
INSERT INTO ESTADOS VALUES (6, 'Cerrada');

-- Introducimos los equipos informáticos con valores 'dummy' en tipo_equipo, marca, modelo, fecha y estado
INSERT INTO EQUIPOS_INFORMATICOS VALUES (1, 'PC-ADM-01', 'Ordenador de administración 1', 'Foo', 'Foo', 'Foo', '01-01-2001 00:00:00', 1, 1);
INSERT INTO EQUIPOS_INFORMATICOS VALUES (2, 'PC-ADM-02', 'Ordenador de administración 2', 'Foo', 'Foo', 'Foo', '01-01-2001 00:00:00', 1, 1);
INSERT INTO EQUIPOS_INFORMATICOS VALUES (3, 'PC-INF-01', 'Ordenador técnico 1', 'Foo', 'Foo', 'Foo', '01-01-2001 00:00:00', 2, 1);
INSERT INTO EQUIPOS_INFORMATICOS VALUES (4, 'PC-INF-02', 'Ordenador técnico 2', 'Foo', 'Foo', 'Foo', '01-01-2001 00:00:00', 2, 1);
INSERT INTO EQUIPOS_INFORMATICOS VALUES (5, 'PC-INF-03', 'Ordenador técnico 3', 'Foo', 'Foo', 'Foo', '01-01-2001 00:00:00', 2, 1);
INSERT INTO EQUIPOS_INFORMATICOS VALUES (6, 'PC-COM-01', 'Ordenador comercial 1', 'Foo', 'Foo', 'Foo', '01-01-2001 00:00:00', 3, 1);
INSERT INTO EQUIPOS_INFORMATICOS VALUES (7, 'IMP-ADM-01', 'Impresora de administración', 'Foo', 'Foo', 'Foo', '01-01-2001 00:00:00', 1, 1);
INSERT INTO EQUIPOS_INFORMATICOS VALUES (8, 'SW-RED-01', 'Switch principal', 'Foo', 'Foo', 'Foo', '01-01-2001 00:00:00', 2, 1);

-- Introducimos las incidencias iniciales con valores 'dummy' en descripcion, fecha_hora_creacion y fecha_registro
INSERT INTO INCIDENCIAS VALUES (1, 'Ordenador no arranca', 'El veloz murciélago hindú comía feliz cardillo y kiwi', '01-01-2001 00:00:00', '', '01-01-2001 00:00:00', 5, 2, 3, 1, 1);
INSERT INTO INCIDENCIAS VALUES (2, 'Problemas con conexión a Internet', 'El veloz murciélago hindú comía feliz cardillo y kiwi', '01-01-2001 00:00:00', '', '01-01-2001 00:00:00', 6, 3, 4, 3, 6);
INSERT INTO INCIDENCIAS VALUES (3, 'No funciona la impresora', 'El veloz murciélago hindú comía feliz cardillo y kiwi', '01-01-2001 00:00:00', '', '01-01-2001 00:00:00', 5, 1, 2, 4, 7);
INSERT INTO INCIDENCIAS VALUES (4, 'Error al iniciar aplicación', 'El veloz murciélago hindú comía feliz cardillo y kiwi', '01-01-2001 00:00:00', '', '01-01-2001 00:00:00', 1, 3, 2, 2, 2);
INSERT INTO INCIDENCIAS VALUES (5, 'Equipo demasiado lento', 'El veloz murciélago hindú comía feliz cardillo y kiwi', '01-01-2001 00:00:00', '', '01-01-2001 00:00:00', 6, 5, 2, 1, 6);
INSERT INTO INCIDENCIAS VALUES (6, 'Sospecha de malware', 'El veloz murciélago hindú comía feliz cardillo y kiwi', '01-01-2001 00:00:00', '', '01-01-2001 00:00:00', 5, 2, 4, 5, 1);
INSERT INTO INCIDENCIAS VALUES (7, 'Problemas de acceso a carpeta compartida', 'El veloz murciélago hindú comía feliz cardillo y kiwi', '01-01-2001 00:00:00', '', '01-01-2001 00:00:00', 6, 1, 2, 3, 6);
INSERT INTO INCIDENCIAS VALUES (8, 'Pantalla azul al arrancar', 'El veloz murciélago hindú comía feliz cardillo y kiwi', '01-01-2001 00:00:00', '', '01-01-2001 00:00:00', 1, 3, 3, 1, 2);
INSERT INTO INCIDENCIAS VALUES (9, 'Actualización de software fallida', 'El veloz murciélago hindú comía feliz cardillo y kiwi', '01-01-2001 00:00:00', '', '01-01-2001 00:00:00', 5, 5, 2, 2, 1);
INSERT INTO INCIDENCIAS VALUES (10, 'Teclado defectuoso', 'El veloz murciélago hindú comía feliz cardillo y kiwi', '01-01-2001 00:00:00', '', '01-01-2001 00:00:00', 6, 1, 1, 1, 6);
INSERT INTO INCIDENCIAS VALUES (11, 'Fallo de conexión de red', 'El veloz murciélago hindú comía feliz cardillo y kiwi', '01-01-2001 00:00:00', '', '01-01-2001 00:00:00', 1, 3, 3, 3, 3);
INSERT INTO INCIDENCIAS VALUES (12, 'Instalación de programa', 'El veloz murciélago hindú comía feliz cardillo y kiwi', '01-01-2001 00:00:00', '', '01-01-2001 00:00:00', 5, 2, 2, 1, 6);