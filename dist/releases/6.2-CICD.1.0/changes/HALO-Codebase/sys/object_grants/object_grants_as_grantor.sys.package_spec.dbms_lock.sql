-- liquibase formatted sql
-- changeset SYS:1764246828399 stripComments:false  logicalFilePath:HALO-Codebase\sys\object_grants\object_grants_as_grantor.sys.package_spec.dbms_lock.sql
-- sqlcl_snapshot src/database/sys/object_grants/object_grants_as_grantor.sys.package_spec.dbms_lock.sql:null:a43e5f0713c0af5727a243f84043ebcdfa4e8348:create

grant execute on sys.dbms_lock to halo;

grant execute on sys.dbms_lock to halodb;

