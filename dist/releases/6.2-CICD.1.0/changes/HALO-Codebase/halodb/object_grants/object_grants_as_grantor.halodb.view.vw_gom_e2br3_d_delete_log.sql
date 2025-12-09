-- liquibase formatted sql
-- changeset HALODB:1764246577937 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_e2br3_d_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_e2br3_d_delete_log.sql:null:3e843c22585b06777fb273a04475233b415e3eb5:create

grant delete on halodb.vw_gom_e2br3_d_delete_log to halo;

grant insert on halodb.vw_gom_e2br3_d_delete_log to halo;

grant select on halodb.vw_gom_e2br3_d_delete_log to halo with grant option;

grant select on halodb.vw_gom_e2br3_d_delete_log to interface_datamart with grant option;

grant update on halodb.vw_gom_e2br3_d_delete_log to halo;

