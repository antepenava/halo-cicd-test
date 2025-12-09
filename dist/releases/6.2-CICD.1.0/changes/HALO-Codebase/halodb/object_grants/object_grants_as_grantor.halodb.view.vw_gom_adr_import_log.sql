-- liquibase formatted sql
-- changeset HALODB:1764246573874 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_adr_import_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_adr_import_log.sql:null:f1e81dda2d27af217e267df5aecaa5dab776a2f6:create

grant delete on halodb.vw_gom_adr_import_log to halo;

grant insert on halodb.vw_gom_adr_import_log to halo;

grant select on halodb.vw_gom_adr_import_log to halo with grant option;

grant select on halodb.vw_gom_adr_import_log to interface_datamart with grant option;

grant update on halodb.vw_gom_adr_import_log to halo;

