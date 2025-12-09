-- liquibase formatted sql
-- changeset HALODB:1764246578178 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_e2br3_e_x_references_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_e2br3_e_x_references_delete_log.sql:null:d53440e815519718ad1b11b1bc5eb7b97a62411d:create

grant delete on halodb.vw_gom_e2br3_e_x_references_delete_log to halo;

grant insert on halodb.vw_gom_e2br3_e_x_references_delete_log to halo;

grant select on halodb.vw_gom_e2br3_e_x_references_delete_log to halo;

grant select on halodb.vw_gom_e2br3_e_x_references_delete_log to interface_datamart with grant option;

grant update on halodb.vw_gom_e2br3_e_x_references_delete_log to halo;

