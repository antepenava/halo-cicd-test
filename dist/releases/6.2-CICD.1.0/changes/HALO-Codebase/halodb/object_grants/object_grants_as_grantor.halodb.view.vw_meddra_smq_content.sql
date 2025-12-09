-- liquibase formatted sql
-- changeset HALODB:1764246591946 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_meddra_smq_content.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_meddra_smq_content.sql:null:8b952c6494fde64d4d4a9f3368b4e47c440994ec:create

grant delete on halodb.vw_meddra_smq_content to halo;

grant insert on halodb.vw_meddra_smq_content to halo;

grant select on halodb.vw_meddra_smq_content to halo with grant option;

grant select on halodb.vw_meddra_smq_content to interface_datamart with grant option;

grant update on halodb.vw_meddra_smq_content to halo;

