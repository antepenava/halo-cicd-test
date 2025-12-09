-- liquibase formatted sql
-- changeset HALODB:1764246584406 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_usergroups_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_usergroups_delete_log.sql:null:ec48340d7050f35a253b6b06935d05592a6938d7:create

grant delete on halodb.vw_gom_usergroups_delete_log to halo;

grant insert on halodb.vw_gom_usergroups_delete_log to halo;

grant select on halodb.vw_gom_usergroups_delete_log to halo with grant option;

grant select on halodb.vw_gom_usergroups_delete_log to interface_datamart with grant option;

grant update on halodb.vw_gom_usergroups_delete_log to halo;

