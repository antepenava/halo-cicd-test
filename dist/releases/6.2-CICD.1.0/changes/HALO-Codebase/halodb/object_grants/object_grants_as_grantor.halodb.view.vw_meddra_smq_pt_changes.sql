-- liquibase formatted sql
-- changeset HALODB:1764246592134 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_meddra_smq_pt_changes.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_meddra_smq_pt_changes.sql:null:93f11ec381dcd33c7159878dc77927d356f9adf9:create

grant delete on halodb.vw_meddra_smq_pt_changes to halo;

grant insert on halodb.vw_meddra_smq_pt_changes to halo;

grant select on halodb.vw_meddra_smq_pt_changes to halo with grant option;

grant select on halodb.vw_meddra_smq_pt_changes to interface_datamart with grant option;

grant update on halodb.vw_meddra_smq_pt_changes to halo;

