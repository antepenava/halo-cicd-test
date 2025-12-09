-- liquibase formatted sql
-- changeset HALODB:1764246594947 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_nca_ref_multi_dev_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_nca_ref_multi_dev_delete_log.sql:null:4dfc7e4b4e758527d7f47423c9459c7ae7c11f30:create

grant delete on halodb.vw_mir_nca_ref_multi_dev_delete_log to halo;

grant insert on halodb.vw_mir_nca_ref_multi_dev_delete_log to halo;

grant select on halodb.vw_mir_nca_ref_multi_dev_delete_log to halo with grant option;

grant select on halodb.vw_mir_nca_ref_multi_dev_delete_log to interface_datamart with grant option;

grant update on halodb.vw_mir_nca_ref_multi_dev_delete_log to halo;

