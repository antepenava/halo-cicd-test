-- liquibase formatted sql
-- changeset HALODB:1764329263792 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_full_drug_code_search_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_full_drug_code_search_e.sql:null:93223c0798b7cbc1006423558176b1ebc157a254:create

create index halodb.idx_whodd_c_full_drug_code_search_e on
    halodb.whodd_c_full (
        drug_code_search,
        whodd_c_version_id,
        entity_id
    );

