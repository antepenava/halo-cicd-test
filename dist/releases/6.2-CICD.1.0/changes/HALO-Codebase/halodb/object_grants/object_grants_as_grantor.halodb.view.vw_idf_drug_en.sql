-- liquibase formatted sql
-- changeset HALODB:1764246586964 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_idf_drug_en.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_idf_drug_en.sql:null:86ceb0f4df3d96399ae6ff71869107cb324aeac1:create

grant delete on halodb.vw_idf_drug_en to halo;

grant insert on halodb.vw_idf_drug_en to halo;

grant select on halodb.vw_idf_drug_en to halo with grant option;

grant select on halodb.vw_idf_drug_en to interface_datamart with grant option;

grant update on halodb.vw_idf_drug_en to halo;

