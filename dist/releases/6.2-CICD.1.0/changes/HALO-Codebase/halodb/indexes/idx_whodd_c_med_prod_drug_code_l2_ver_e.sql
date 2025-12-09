-- liquibase formatted sql
-- changeset HALODB:1764329269756 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_med_prod_drug_code_l2_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_med_prod_drug_code_l2_ver_e.sql:null:b00030db4148a33066ac76088ad1410c08502ddb:create

create index halodb.idx_whodd_c_med_prod_drug_code_l2_ver_e on
    halodb.whodd_c_med_prod (
        drug_code_l2,
        whodd_c_version_id,
        entity_id
    );

