-- liquibase formatted sql
-- changeset HALODB:1764329258724 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_link_korea_version_ver_lang_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_link_korea_version_ver_lang_e.sql:null:f409f72821233d07e1e18037ba7c62e7905a042c:create

create unique index halodb.idx_whodd_b_link_korea_version_ver_lang_e on
    halodb.whodd_b_link_korea_version (
        version,
        entity_id
    );

