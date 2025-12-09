-- liquibase formatted sql
-- changeset HALODB:1764246577555 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_e2br3_d_7_1_r_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_e2br3_d_7_1_r_delete_log.sql:null:ce67099ac6944f177c2d3c0af6e377698971664f:create

grant delete on halodb.vw_gom_e2br3_d_7_1_r_delete_log to halo;

grant insert on halodb.vw_gom_e2br3_d_7_1_r_delete_log to halo;

grant select on halodb.vw_gom_e2br3_d_7_1_r_delete_log to halo with grant option;

grant select on halodb.vw_gom_e2br3_d_7_1_r_delete_log to interface_datamart with grant option;

grant update on halodb.vw_gom_e2br3_d_7_1_r_delete_log to halo;

