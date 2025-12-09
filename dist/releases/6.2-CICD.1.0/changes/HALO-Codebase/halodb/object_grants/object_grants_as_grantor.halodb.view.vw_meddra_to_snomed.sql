-- liquibase formatted sql
-- changeset HALODB:1764246592600 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_meddra_to_snomed.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_meddra_to_snomed.sql:null:22d81953ab171c710e0e0cbb62978e56417ee66a:create

grant delete on halodb.vw_meddra_to_snomed to halo;

grant insert on halodb.vw_meddra_to_snomed to halo;

grant select on halodb.vw_meddra_to_snomed to halo with grant option;

grant select on halodb.vw_meddra_to_snomed to interface_datamart with grant option;

grant update on halodb.vw_meddra_to_snomed to halo;

