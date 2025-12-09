-- liquibase formatted sql
-- changeset HALODB:1764246600070 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_snomed_to_meddra.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_snomed_to_meddra.sql:null:c2ee708a5bc4e550463dba95da8a8894abcf0ee0:create

grant delete on halodb.vw_snomed_to_meddra to halo;

grant insert on halodb.vw_snomed_to_meddra to halo;

grant select on halodb.vw_snomed_to_meddra to halo with grant option;

grant select on halodb.vw_snomed_to_meddra to interface_datamart with grant option;

grant update on halodb.vw_snomed_to_meddra to halo;

