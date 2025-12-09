-- liquibase formatted sql
-- changeset HALODB:1764246594908 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_nca_ref_multi_dev.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_nca_ref_multi_dev.sql:null:1aa99d01c4a0a115e28c6e8c9dff345fee7e32c1:create

grant delete on halodb.vw_mir_nca_ref_multi_dev to halo;

grant insert on halodb.vw_mir_nca_ref_multi_dev to halo;

grant select on halodb.vw_mir_nca_ref_multi_dev to halo with grant option;

grant select on halodb.vw_mir_nca_ref_multi_dev to interface_datamart with grant option;

grant update on halodb.vw_mir_nca_ref_multi_dev to halo;

