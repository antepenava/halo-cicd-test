-- liquibase formatted sql
-- changeset HALODB:1764329286890 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_version_ver_lang_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_version_ver_lang_e.sql:null:2136ff1aecd79af7366b3e3a7d73249cab6bc07e:create

create unique index halodb.idx_whodd_sdg_version_ver_lang_e on
    halodb.whodd_sdg_version (
        version,
        language_code,
        entity_id
    );

