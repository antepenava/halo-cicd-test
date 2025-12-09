-- liquibase formatted sql
-- changeset HALODB:1764246577482 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_e2br3_d_10_8_r_substance_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_e2br3_d_10_8_r_substance_delete_log.sql:null:0c4f108c4becb9735d20d900a23c1ceef894d0f4:create

grant delete on halodb.vw_gom_e2br3_d_10_8_r_substance_delete_log to halo;

grant insert on halodb.vw_gom_e2br3_d_10_8_r_substance_delete_log to halo;

grant select on halodb.vw_gom_e2br3_d_10_8_r_substance_delete_log to halo with grant option;

grant select on halodb.vw_gom_e2br3_d_10_8_r_substance_delete_log to interface_datamart with grant option;

grant update on halodb.vw_gom_e2br3_d_10_8_r_substance_delete_log to halo;

