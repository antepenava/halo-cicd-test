-- liquibase formatted sql
-- changeset HALODB:1764246577636 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_e2br3_d_8_r_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_e2br3_d_8_r_delete_log.sql:null:f84c29ea90b9600ffeb87d98b38282da5580c30e:create

grant delete on halodb.vw_gom_e2br3_d_8_r_delete_log to halo;

grant insert on halodb.vw_gom_e2br3_d_8_r_delete_log to halo;

grant select on halodb.vw_gom_e2br3_d_8_r_delete_log to halo with grant option;

grant select on halodb.vw_gom_e2br3_d_8_r_delete_log to interface_datamart with grant option;

grant update on halodb.vw_gom_e2br3_d_8_r_delete_log to halo;

