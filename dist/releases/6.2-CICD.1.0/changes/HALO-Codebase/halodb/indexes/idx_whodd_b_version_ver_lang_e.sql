-- liquibase formatted sql
-- changeset HALODB:1764329261495 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_version_ver_lang_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_version_ver_lang_e.sql:null:9a37f4f5c704fadbe016a93c4b49734029285544:create

create unique index halodb.idx_whodd_b_version_ver_lang_e on
    halodb.whodd_b_version (
        version,
        language_code,
        entity_id
    );

