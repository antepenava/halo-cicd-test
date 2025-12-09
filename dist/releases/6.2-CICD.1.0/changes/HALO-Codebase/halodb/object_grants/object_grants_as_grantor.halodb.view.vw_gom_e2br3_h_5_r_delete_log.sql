-- liquibase formatted sql
-- changeset HALODB:1764246579096 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_e2br3_h_5_r_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_e2br3_h_5_r_delete_log.sql:null:5ff3a908fa13f6c5db8ae9083f03bd5402293ea6:create

grant delete on halodb.vw_gom_e2br3_h_5_r_delete_log to halo;

grant insert on halodb.vw_gom_e2br3_h_5_r_delete_log to halo;

grant select on halodb.vw_gom_e2br3_h_5_r_delete_log to halo with grant option;

grant select on halodb.vw_gom_e2br3_h_5_r_delete_log to interface_datamart with grant option;

grant update on halodb.vw_gom_e2br3_h_5_r_delete_log to halo;

