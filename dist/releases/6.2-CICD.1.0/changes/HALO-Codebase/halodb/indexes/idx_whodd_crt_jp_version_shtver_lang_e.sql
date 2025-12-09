-- liquibase formatted sql
-- changeset HALODB:1764329282937 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_crt_jp_version_shtver_lang_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_crt_jp_version_shtver_lang_e.sql:null:06515c907bf728d9e0b2cc1e358b843432773451:create

create unique index halodb.idx_whodd_crt_jp_version_shtver_lang_e on
    halodb.whodd_crt_jp_version (
        short_version,
        language_code,
        entity_id
    );

