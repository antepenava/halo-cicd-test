-- liquibase formatted sql
-- changeset HALODB:1764329286828 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_version_shtver_lang_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_version_shtver_lang_e.sql:null:5f4cd96c4ea11bfd0afa578d19dd536f18b2521a:create

create unique index halodb.idx_whodd_sdg_version_shtver_lang_e on
    halodb.whodd_sdg_version (
        short_version,
        language_code,
        entity_id
    );

