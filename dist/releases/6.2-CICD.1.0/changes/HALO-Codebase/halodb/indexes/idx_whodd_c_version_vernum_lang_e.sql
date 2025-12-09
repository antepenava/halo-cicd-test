-- liquibase formatted sql
-- changeset HALODB:1764329279426 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_version_vernum_lang_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_version_vernum_lang_e.sql:null:83ac3409cbabc43665753f91e7e7cffca47d1187:create

create unique index halodb.idx_whodd_c_version_vernum_lang_e on
    halodb.whodd_c_version (
        version_date_number,
        language_code,
        entity_id
    );

