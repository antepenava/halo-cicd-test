-- liquibase formatted sql
-- changeset HALODB:1764246573844 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_adr_comm_import_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_adr_comm_import_log.sql:null:cb69e4968446cf827a9609593a27114f6ccc0237:create

grant delete on halodb.vw_gom_adr_comm_import_log to halo;

grant insert on halodb.vw_gom_adr_comm_import_log to halo;

grant select on halodb.vw_gom_adr_comm_import_log to halo with grant option;

grant select on halodb.vw_gom_adr_comm_import_log to interface_datamart with grant option;

grant update on halodb.vw_gom_adr_comm_import_log to halo;

