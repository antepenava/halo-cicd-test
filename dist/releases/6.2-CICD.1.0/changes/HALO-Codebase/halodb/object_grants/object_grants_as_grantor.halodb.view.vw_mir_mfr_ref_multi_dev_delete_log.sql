-- liquibase formatted sql
-- changeset HALODB:1764246594786 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_mfr_ref_multi_dev_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_mfr_ref_multi_dev_delete_log.sql:null:69e4a6213d0da95627f9b8eac0f03632e42f56d8:create

grant delete on halodb.vw_mir_mfr_ref_multi_dev_delete_log to halo;

grant insert on halodb.vw_mir_mfr_ref_multi_dev_delete_log to halo;

grant select on halodb.vw_mir_mfr_ref_multi_dev_delete_log to halo with grant option;

grant select on halodb.vw_mir_mfr_ref_multi_dev_delete_log to interface_datamart with grant option;

grant update on halodb.vw_mir_mfr_ref_multi_dev_delete_log to halo;

