-- liquibase formatted sql
-- changeset HALODB:1764246577807 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_e2br3_d_9_2_r_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_e2br3_d_9_2_r_delete_log.sql:null:b82e0067abd2d6b4fce0502ce71ea9ee1ae1cf35:create

grant delete on halodb.vw_gom_e2br3_d_9_2_r_delete_log to halo;

grant insert on halodb.vw_gom_e2br3_d_9_2_r_delete_log to halo;

grant select on halodb.vw_gom_e2br3_d_9_2_r_delete_log to halo with grant option;

grant select on halodb.vw_gom_e2br3_d_9_2_r_delete_log to interface_datamart with grant option;

grant update on halodb.vw_gom_e2br3_d_9_2_r_delete_log to halo;

