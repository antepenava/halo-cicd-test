-- liquibase formatted sql
-- changeset HALODB:1764329269902 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_med_prod_drug_code_l4_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_med_prod_drug_code_l4_ver_e.sql:null:1e9972ad4828cd06d0520d04dd1b37085e0037f2:create

create index halodb.idx_whodd_c_med_prod_drug_code_l4_ver_e on
    halodb.whodd_c_med_prod (
        drug_code_l4,
        whodd_c_version_id,
        entity_id
    );

