-- liquibase formatted sql
-- changeset HALODB:1764246600108 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_snomed_to_meddra_load.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_snomed_to_meddra_load.sql:null:b1123e8b836e167aed743eb165bde9749a78cd5f:create

grant select on halodb.vw_snomed_to_meddra_load to halo;

grant select on halodb.vw_snomed_to_meddra_load to interface_datamart with grant option;

