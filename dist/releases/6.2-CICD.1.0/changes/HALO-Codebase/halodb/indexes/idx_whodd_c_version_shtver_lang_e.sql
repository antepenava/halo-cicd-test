-- liquibase formatted sql
-- changeset HALODB:1764329279265 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_version_shtver_lang_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_version_shtver_lang_e.sql:null:76194c4b2004db452886905a2a869370ed3f278b:create

create unique index halodb.idx_whodd_c_version_shtver_lang_e on
    halodb.whodd_c_version (
        short_version,
        language_code,
        entity_id
    );

