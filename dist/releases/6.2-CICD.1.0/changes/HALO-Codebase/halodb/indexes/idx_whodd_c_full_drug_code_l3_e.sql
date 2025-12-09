-- liquibase formatted sql
-- changeset HALODB:1764329263585 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_full_drug_code_l3_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_full_drug_code_l3_e.sql:null:6bac43148109496818b953e201a2e9c02898ca6f:create

create index halodb.idx_whodd_c_full_drug_code_l3_e on
    halodb.whodd_c_full (
        drug_code_l3,
        whodd_c_version_id,
        entity_id
    );

