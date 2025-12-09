-- liquibase formatted sql
-- changeset HALODB:1764246593102 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_contact_info_reporter_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_contact_info_reporter_delete_log.sql:null:dca86eb33ba4c32854a2f99bab0facf0258927c6:create

grant delete on halodb.vw_mir_contact_info_reporter_delete_log to halo;

grant insert on halodb.vw_mir_contact_info_reporter_delete_log to halo;

grant select on halodb.vw_mir_contact_info_reporter_delete_log to halo with grant option;

grant select on halodb.vw_mir_contact_info_reporter_delete_log to interface_datamart with grant option;

grant update on halodb.vw_mir_contact_info_reporter_delete_log to halo;

