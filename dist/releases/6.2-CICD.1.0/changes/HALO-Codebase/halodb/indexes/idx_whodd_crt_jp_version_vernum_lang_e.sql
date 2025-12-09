-- liquibase formatted sql
-- changeset HALODB:1764329283077 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_crt_jp_version_vernum_lang_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_crt_jp_version_vernum_lang_e.sql:null:3524f3b72ac0614be0cf9e17e63c3338147e680f:create

create unique index halodb.idx_whodd_crt_jp_version_vernum_lang_e on
    halodb.whodd_crt_jp_version (
        version_date_number,
        language_code,
        entity_id
    );

