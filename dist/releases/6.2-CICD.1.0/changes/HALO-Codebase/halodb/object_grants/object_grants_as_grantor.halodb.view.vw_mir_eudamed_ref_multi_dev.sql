-- liquibase formatted sql
-- changeset HALODB:1764246594164 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_eudamed_ref_multi_dev.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_eudamed_ref_multi_dev.sql:null:0625b17a74d7b0d4f1b28332cf5179466d0823ad:create

grant delete on halodb.vw_mir_eudamed_ref_multi_dev to halo;

grant insert on halodb.vw_mir_eudamed_ref_multi_dev to halo;

grant select on halodb.vw_mir_eudamed_ref_multi_dev to halo with grant option;

grant select on halodb.vw_mir_eudamed_ref_multi_dev to interface_datamart with grant option;

grant update on halodb.vw_mir_eudamed_ref_multi_dev to halo;

