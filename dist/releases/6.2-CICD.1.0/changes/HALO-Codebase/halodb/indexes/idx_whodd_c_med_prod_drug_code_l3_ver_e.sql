-- liquibase formatted sql
-- changeset HALODB:1764329269827 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_med_prod_drug_code_l3_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_med_prod_drug_code_l3_ver_e.sql:null:a81f13b5c131302bba301a291bb0aa8fade94c40:create

create index halodb.idx_whodd_c_med_prod_drug_code_l3_ver_e on
    halodb.whodd_c_med_prod (
        drug_code_l3,
        whodd_c_version_id,
        entity_id
    );

