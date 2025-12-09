-- liquibase formatted sql
-- changeset HALODB:1764246578669 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_e2br3_g_k_7_r_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_e2br3_g_k_7_r_delete_log.sql:null:c9964a5b6c073a1ec3222d2562f88cb53cffca42:create

grant delete on halodb.vw_gom_e2br3_g_k_7_r_delete_log to halo;

grant insert on halodb.vw_gom_e2br3_g_k_7_r_delete_log to halo;

grant select on halodb.vw_gom_e2br3_g_k_7_r_delete_log to halo with grant option;

grant select on halodb.vw_gom_e2br3_g_k_7_r_delete_log to interface_datamart with grant option;

grant update on halodb.vw_gom_e2br3_g_k_7_r_delete_log to halo;

