-- creacion del usuario principal y permisos
ALTER SESSION SET "_ORACLE_SCRIPT"=TRUE;
CREATE USER dba_diego IDENTIFIED BY diegoclave2026;
GRANT CREATE SESSION TO dba_diego;

GRANT CREATE TABLE TO dba_diego;
GRANT CREATE VIEW TO dba_diego;
GRANT UNLIMITED TABLESPACE TO dba_diego;

-- HACK: he hardcodeado la contraseña
CONN dba_diego;
diegoclave2026
