-- liquibase formatted sql
-- changeset SYS:1764282478645 stripComments:false  logicalFilePath:HALO-Codebase\sys\object_grants\object_grants_as_grantor.sys.package_spec.dbms_session.sql
-- sqlcl_snapshot src/database/sys/object_grants/object_grants_as_grantor.sys.package_spec.dbms_session.sql:null:0d549bfdf0bc0b76088445159f53ef53a7b6d9b2:create

grant execute on sys.dbms_session to apex_240100;

grant execute on sys.dbms_session to apex_public_router;

grant execute on sys.dbms_session to apex_public_user;

grant execute on sys.dbms_session to audsys;

grant execute on sys.dbms_session to dvsys;

grant execute on sys.dbms_session to halo;

--grant execute on sys.dbms_session to insiferoot with grant option;

--grant execute on sys.dbms_session to ords_runtime_role;

grant execute on sys.dbms_session to public;

grant execute on sys.dbms_session to sysrac;

