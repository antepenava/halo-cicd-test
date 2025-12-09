-- liquibase formatted sql
-- changeset HALODB:1764329263719 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_full_drug_code_l5_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_full_drug_code_l5_e.sql:null:3c8700371a07a9cabf9ff052ada6fa27e8c4951a:create

create index halodb.idx_whodd_c_full_drug_code_l5_e on
    halodb.whodd_c_full (
        drug_code_l5,
        whodd_c_version_id,
        entity_id
    );

