-- liquibase formatted sql
-- changeset HALODB:1764246591865 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_meddra_smq_config.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_meddra_smq_config.sql:null:44ecbe5220f43c447e4db31e512fb77362add680:create

grant delete on halodb.vw_meddra_smq_config to halo;

grant delete on halodb.vw_meddra_smq_config to interface_datamart;

grant insert on halodb.vw_meddra_smq_config to halo;

grant insert on halodb.vw_meddra_smq_config to interface_datamart;

grant select on halodb.vw_meddra_smq_config to halo with grant option;

grant select on halodb.vw_meddra_smq_config to interface_datamart with grant option;

grant update on halodb.vw_meddra_smq_config to halo;

grant update on halodb.vw_meddra_smq_config to interface_datamart;

