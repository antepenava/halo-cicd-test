-- liquibase formatted sql
-- changeset HALODB:1764329263444 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_full_drug_code_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_full_drug_code_e.sql:null:472402d5eeeeb829a818a21b0c6db5e2fdbb5fe0:create

create index halodb.idx_whodd_c_full_drug_code_e on
    halodb.whodd_c_full (
        drug_code,
        whodd_c_version_id,
        entity_id
    );

