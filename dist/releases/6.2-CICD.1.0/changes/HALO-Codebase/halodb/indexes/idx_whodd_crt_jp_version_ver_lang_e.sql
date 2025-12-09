-- liquibase formatted sql
-- changeset HALODB:1764329283005 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_crt_jp_version_ver_lang_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_crt_jp_version_ver_lang_e.sql:null:20e3dc9dd603f4b52daa712bdb414effa526f795:create

create unique index halodb.idx_whodd_crt_jp_version_ver_lang_e on
    halodb.whodd_crt_jp_version (
        version,
        language_code,
        entity_id
    );

