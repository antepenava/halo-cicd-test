-- liquibase formatted sql
-- changeset HALODB:1764325002395 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_e2br3_g_k.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_e2br3_g_k.sql:null:37e2b1796ee8f54e6c8d9fe022985f90169941eb:create

grant delete on halodb.vw_gom_e2br3_g_k to halo;

grant insert on halodb.vw_gom_e2br3_g_k to halo;

grant select on halodb.vw_gom_e2br3_g_k to halo with grant option;

grant select on halodb.vw_gom_e2br3_g_k to interface_datamart with grant option;

-- grant select on halodb.vw_gom_e2br3_g_k to utplsql3;

grant update on halodb.vw_gom_e2br3_g_k to halo;

