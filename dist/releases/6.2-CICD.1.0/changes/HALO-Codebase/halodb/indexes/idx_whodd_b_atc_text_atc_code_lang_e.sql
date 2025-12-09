-- liquibase formatted sql
-- changeset HALODB:1764329254171 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_atc_text_atc_code_lang_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_atc_text_atc_code_lang_e.sql:null:7a04b12dc47c8f06e5d948c35baeee9888d34961:create

create index halodb.idx_whodd_b_atc_text_atc_code_lang_e on
    halodb.whodd_b_atc_text (
        atc_code,
        language_code,
        entity_id
    );

