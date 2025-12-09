-- liquibase formatted sql
-- changeset HALODB:1764329269976 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_med_prod_drug_code_l5_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_med_prod_drug_code_l5_ver_e.sql:null:968a7c317eddc2554a94b07a85ef476368e731d9:create

create index halodb.idx_whodd_c_med_prod_drug_code_l5_ver_e on
    halodb.whodd_c_med_prod (
        drug_code_l5,
        whodd_c_version_id,
        entity_id
    );

