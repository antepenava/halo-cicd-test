-- liquibase formatted sql
-- changeset HALODB:1764246574121 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_attachment_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_attachment_delete_log.sql:null:cef6ed3b1b8ad5abdfa81c820c9321ac03293ba7:create

grant delete on halodb.vw_gom_attachment_delete_log to halo;

grant insert on halodb.vw_gom_attachment_delete_log to halo;

grant select on halodb.vw_gom_attachment_delete_log to halo with grant option;

grant select on halodb.vw_gom_attachment_delete_log to interface_datamart with grant option;

grant update on halodb.vw_gom_attachment_delete_log to halo;

