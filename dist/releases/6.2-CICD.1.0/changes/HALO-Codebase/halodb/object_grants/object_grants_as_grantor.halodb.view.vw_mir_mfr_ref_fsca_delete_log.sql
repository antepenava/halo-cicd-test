-- liquibase formatted sql
-- changeset HALODB:1764246594711 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_mfr_ref_fsca_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_mfr_ref_fsca_delete_log.sql:null:5b3ca0be553affa61b250a697771d74ddbce8e71:create

grant delete on halodb.vw_mir_mfr_ref_fsca_delete_log to halo;

grant insert on halodb.vw_mir_mfr_ref_fsca_delete_log to halo;

grant select on halodb.vw_mir_mfr_ref_fsca_delete_log to halo with grant option;

grant select on halodb.vw_mir_mfr_ref_fsca_delete_log to interface_datamart with grant option;

grant update on halodb.vw_mir_mfr_ref_fsca_delete_log to halo;

