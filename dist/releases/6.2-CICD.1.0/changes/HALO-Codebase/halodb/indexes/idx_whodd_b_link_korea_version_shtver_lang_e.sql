-- liquibase formatted sql
-- changeset HALODB:1764329258676 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_link_korea_version_shtver_lang_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_link_korea_version_shtver_lang_e.sql:null:ac531a7ebcf959f4be6b67b849446ef5eacb795e:create

create unique index halodb.idx_whodd_b_link_korea_version_shtver_lang_e on
    halodb.whodd_b_link_korea_version (
        short_version,
        entity_id
    );

