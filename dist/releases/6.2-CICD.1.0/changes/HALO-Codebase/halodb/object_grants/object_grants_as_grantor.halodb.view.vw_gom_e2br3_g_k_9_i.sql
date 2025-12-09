-- liquibase formatted sql
-- changeset HALODB:1764325002820 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_e2br3_g_k_9_i.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_e2br3_g_k_9_i.sql:null:3a86f629b3bf2429256cf025c4214879817dad07:create

grant delete on halodb.vw_gom_e2br3_g_k_9_i to halo;

grant insert on halodb.vw_gom_e2br3_g_k_9_i to halo;

grant select on halodb.vw_gom_e2br3_g_k_9_i to halo with grant option;

grant select on halodb.vw_gom_e2br3_g_k_9_i to interface_datamart with grant option;

-- grant select on halodb.vw_gom_e2br3_g_k_9_i to utplsql3;

grant update on halodb.vw_gom_e2br3_g_k_9_i to halo;

