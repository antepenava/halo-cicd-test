-- liquibase formatted sql
-- changeset HALODB:1764329263653 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_full_drug_code_l4_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_full_drug_code_l4_e.sql:null:081a0eb066086d8eb0f9bd51edb2ff83f0901b08:create

create index halodb.idx_whodd_c_full_drug_code_l4_e on
    halodb.whodd_c_full (
        drug_code_l4,
        whodd_c_version_id,
        entity_id
    );

