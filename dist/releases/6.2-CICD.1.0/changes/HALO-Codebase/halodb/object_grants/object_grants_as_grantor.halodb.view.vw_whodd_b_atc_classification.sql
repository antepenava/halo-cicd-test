-- liquibase formatted sql
-- changeset HALODB:1764246600970 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_b_atc_classification.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_b_atc_classification.sql:null:6a45b43a99b40b612a898abbb2e8f068f059259c:create

grant delete on halodb.vw_whodd_b_atc_classification to halo;

grant insert on halodb.vw_whodd_b_atc_classification to halo;

grant select on halodb.vw_whodd_b_atc_classification to halo with grant option;

grant select on halodb.vw_whodd_b_atc_classification to interface_datamart with grant option;

grant update on halodb.vw_whodd_b_atc_classification to halo;

