# PLAN DE EJECUCIÓN

## Pre-Ampliación

Se deberán ejecutar los archivos situados en la carpeta *'01_BASE_ORIGINAL'* en el siguiente orden:
1. *00_creacion_usuario.sql*
    - Este script ejecuta la creación del usuario, le otorga permisos y entonces se conecta.
2. *01_creacion_tablas.sql*
    - Este script crea todas las tablas de la BBDD pre-ampliación.
3. *02_datos_iniciales.sql*
    - Este script inserta todos los datos de prueba pre-ampliación a la BBDD.

## Ampliaciones

**Ampliación Nivel Medio**
> Se ha elegido la ampliación de nivel medio 'Contratos y proveedores de mantenimiento'

Se deberá ejecutar el siguiente archivo, situado en la carpeta *'02_AMPLIACIONES'*:
1. *03_ampliaciones_contratos.sql*
    - Este script ejecuta la creación de tablas de la ampliación de contratos y proovedores de mantenimiento.