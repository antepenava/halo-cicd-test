-- liquibase formatted sql
-- changeset HALODB:1764246592096 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_meddra_smq_llt_changes.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_meddra_smq_llt_changes.sql:null:4178e29632cd3d296ba2f8e0e140a03a6eee9402:create

grant delete on halodb.vw_meddra_smq_llt_changes to halo;

grant insert on halodb.vw_meddra_smq_llt_changes to halo;

grant select on halodb.vw_meddra_smq_llt_changes to halo with grant option;

grant select on halodb.vw_meddra_smq_llt_changes to interface_datamart with grant option;

grant update on halodb.vw_meddra_smq_llt_changes to halo;

