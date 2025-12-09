-- liquibase formatted sql
-- changeset HALODB:1764246586918 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_idf_drug_combined.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_idf_drug_combined.sql:null:04900b1eaff5df449d3686069b35d8cce7285d55:create

grant delete on halodb.vw_idf_drug_combined to halo;

grant insert on halodb.vw_idf_drug_combined to halo;

grant select on halodb.vw_idf_drug_combined to halo with grant option;

grant select on halodb.vw_idf_drug_combined to interface_datamart with grant option;

grant update on halodb.vw_idf_drug_combined to halo;

