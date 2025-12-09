-- liquibase formatted sql
-- changeset HALODB:1764246578759 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_e2br3_g_k_9_i_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_e2br3_g_k_9_i_delete_log.sql:null:fd02a51979e2a5739b093b7dc7ff7f2d6b5967b0:create

grant delete on halodb.vw_gom_e2br3_g_k_9_i_delete_log to halo;

grant insert on halodb.vw_gom_e2br3_g_k_9_i_delete_log to halo;

grant select on halodb.vw_gom_e2br3_g_k_9_i_delete_log to halo with grant option;

grant select on halodb.vw_gom_e2br3_g_k_9_i_delete_log to interface_datamart with grant option;

grant update on halodb.vw_gom_e2br3_g_k_9_i_delete_log to halo;

