-- liquibase formatted sql
-- changeset HALODB:1764325002089 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_e2br3_e.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_e2br3_e.sql:null:52dddbd4b0680cef53e2dd5c80db70325339d0a0:create

grant delete on halodb.vw_gom_e2br3_e to halo;

grant insert on halodb.vw_gom_e2br3_e to halo;

grant select on halodb.vw_gom_e2br3_e to halo with grant option;

grant select on halodb.vw_gom_e2br3_e to interface_datamart with grant option;

-- grant select on halodb.vw_gom_e2br3_e to utplsql3;

grant update on halodb.vw_gom_e2br3_e to halo;

