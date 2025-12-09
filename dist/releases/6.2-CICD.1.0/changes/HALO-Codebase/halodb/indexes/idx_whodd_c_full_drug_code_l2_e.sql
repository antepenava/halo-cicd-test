-- liquibase formatted sql
-- changeset HALODB:1764329263517 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_full_drug_code_l2_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_full_drug_code_l2_e.sql:null:3ad1a3db4d02c7975648898815c375f9f7118c12:create

create index halodb.idx_whodd_c_full_drug_code_l2_e on
    halodb.whodd_c_full (
        drug_code_l2,
        whodd_c_version_id,
        entity_id
    );

