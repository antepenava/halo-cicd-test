-- liquibase formatted sql
-- changeset SYS:1764246828355 stripComments:false  logicalFilePath:HALO-Codebase\sys\object_grants\object_grants_as_grantor.sys.package_spec.dbms_crypto.sql
-- sqlcl_snapshot src/database/sys/object_grants/object_grants_as_grantor.sys.package_spec.dbms_crypto.sql:null:0de8acca08c36d93b774ed77bba6cf8cb34c047d:create

grant execute on sys.dbms_crypto to halo;

grant execute on sys.dbms_crypto to halodb;

