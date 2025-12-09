-- liquibase formatted sql
-- changeset HALODB:1764246594207 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_eudamed_ref_multi_dev_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_eudamed_ref_multi_dev_delete_log.sql:null:74a2ed8b2c4f07f0f1b2504c97ac17b4c0c43f92:create

grant delete on halodb.vw_mir_eudamed_ref_multi_dev_delete_log to halo;

grant insert on halodb.vw_mir_eudamed_ref_multi_dev_delete_log to halo;

grant select on halodb.vw_mir_eudamed_ref_multi_dev_delete_log to halo with grant option;

grant select on halodb.vw_mir_eudamed_ref_multi_dev_delete_log to interface_datamart with grant option;

grant update on halodb.vw_mir_eudamed_ref_multi_dev_delete_log to halo;

