-- liquibase formatted sql
-- changeset HALODB:1764246578404 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_e2br3_g_k_10_r_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_e2br3_g_k_10_r_delete_log.sql:null:011e998198ea56e62d7fa1065634045d098c983e:create

grant delete on halodb.vw_gom_e2br3_g_k_10_r_delete_log to halo;

grant insert on halodb.vw_gom_e2br3_g_k_10_r_delete_log to halo;

grant select on halodb.vw_gom_e2br3_g_k_10_r_delete_log to halo with grant option;

grant select on halodb.vw_gom_e2br3_g_k_10_r_delete_log to interface_datamart with grant option;

grant update on halodb.vw_gom_e2br3_g_k_10_r_delete_log to halo;

