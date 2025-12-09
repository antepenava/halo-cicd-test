-- liquibase formatted sql
-- changeset HALODB:1764246577188 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_e2br3_c_x_references_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_e2br3_c_x_references_delete_log.sql:null:094ecde5f6494aac93f2f698ee57a6426bfa7146:create

grant delete on halodb.vw_gom_e2br3_c_x_references_delete_log to halo;

grant insert on halodb.vw_gom_e2br3_c_x_references_delete_log to halo;

grant select on halodb.vw_gom_e2br3_c_x_references_delete_log to halo;

grant select on halodb.vw_gom_e2br3_c_x_references_delete_log to interface_datamart with grant option;

grant update on halodb.vw_gom_e2br3_c_x_references_delete_log to halo;

