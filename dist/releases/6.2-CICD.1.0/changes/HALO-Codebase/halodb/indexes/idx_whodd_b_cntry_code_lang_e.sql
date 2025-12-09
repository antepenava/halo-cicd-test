-- liquibase formatted sql
-- changeset HALODB:1764329255005 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_cntry_code_lang_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_cntry_code_lang_e.sql:null:f0aa6646867bec21727c63c547b74da8bc7ee7d6:create

create index halodb.idx_whodd_b_cntry_code_lang_e on
    halodb.whodd_b_countries (
        country_code,
        language_code,
        entity_id
    );

