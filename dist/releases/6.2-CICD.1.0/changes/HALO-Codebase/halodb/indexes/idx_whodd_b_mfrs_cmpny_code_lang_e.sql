-- liquibase formatted sql
-- changeset HALODB:1764329260454 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_mfrs_cmpny_code_lang_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_mfrs_cmpny_code_lang_e.sql:null:2aa07b1e88ae970e9a388ee04bf994b956dd8a19:create

create index halodb.idx_whodd_b_mfrs_cmpny_code_lang_e on
    halodb.whodd_b_manufacturers (
        company_code,
        language_code,
        entity_id
    );

