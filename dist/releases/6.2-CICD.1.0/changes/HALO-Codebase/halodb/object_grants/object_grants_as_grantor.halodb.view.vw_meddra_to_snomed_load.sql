-- liquibase formatted sql
-- changeset HALODB:1764246592638 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_meddra_to_snomed_load.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_meddra_to_snomed_load.sql:null:c55b57d156947afcc3a4e1c9cd88feaed465d46b:create

grant select on halodb.vw_meddra_to_snomed_load to halo;

grant select on halodb.vw_meddra_to_snomed_load to interface_datamart with grant option;

