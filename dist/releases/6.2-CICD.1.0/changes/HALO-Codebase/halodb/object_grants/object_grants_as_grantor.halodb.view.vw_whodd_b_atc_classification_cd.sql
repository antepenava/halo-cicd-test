-- liquibase formatted sql
-- changeset HALODB:1764246601020 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_b_atc_classification_cd.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_b_atc_classification_cd.sql:null:40e15cc2e527b0097238eb55e5d31d2640fd71bd:create

grant delete on halodb.vw_whodd_b_atc_classification_cd to halo;

grant insert on halodb.vw_whodd_b_atc_classification_cd to halo;

grant select on halodb.vw_whodd_b_atc_classification_cd to halo;

grant select on halodb.vw_whodd_b_atc_classification_cd to interface_datamart;

grant update on halodb.vw_whodd_b_atc_classification_cd to halo;

