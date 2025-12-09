-- liquibase formatted sql
-- changeset HALODB:1764329267969 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_link_korea_version_shtver_lang_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_link_korea_version_shtver_lang_e.sql:null:6f53033221fdf870463a50c40a3b7682ed638b4a:create

create unique index halodb.idx_whodd_c_link_korea_version_shtver_lang_e on
    halodb.whodd_c_link_korea_version (
        short_version,
        entity_id
    );

