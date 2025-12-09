-- liquibase formatted sql
-- changeset HALODB:1764329258778 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_link_korea_version_vernum_lang_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_link_korea_version_vernum_lang_e.sql:null:120f8d93155e51c7cdd9acdbf8e06d331e2c5e14:create

create unique index halodb.idx_whodd_b_link_korea_version_vernum_lang_e on
    halodb.whodd_b_link_korea_version (
        version_date_number,
        entity_id
    );

