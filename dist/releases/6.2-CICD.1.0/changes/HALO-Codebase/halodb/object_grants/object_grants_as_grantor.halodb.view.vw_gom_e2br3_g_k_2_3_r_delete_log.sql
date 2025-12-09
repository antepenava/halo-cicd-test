-- liquibase formatted sql
-- changeset HALODB:1764246578493 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_e2br3_g_k_2_3_r_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_e2br3_g_k_2_3_r_delete_log.sql:null:9b4a7990370c871e6f2dbd12ab19137f0f734e2f:create

grant delete on halodb.vw_gom_e2br3_g_k_2_3_r_delete_log to halo;

grant insert on halodb.vw_gom_e2br3_g_k_2_3_r_delete_log to halo;

grant select on halodb.vw_gom_e2br3_g_k_2_3_r_delete_log to halo with grant option;

grant select on halodb.vw_gom_e2br3_g_k_2_3_r_delete_log to interface_datamart with grant option;

grant update on halodb.vw_gom_e2br3_g_k_2_3_r_delete_log to halo;

