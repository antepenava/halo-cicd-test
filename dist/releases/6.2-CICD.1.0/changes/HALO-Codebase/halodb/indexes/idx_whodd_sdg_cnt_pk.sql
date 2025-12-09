-- liquibase formatted sql
-- changeset HALODB:1764329284860 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_cnt_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_cnt_pk.sql:null:b351418d4fae823b19c3c6c6ad7368a0d171eece:create

create unique index halodb.idx_whodd_sdg_cnt_pk on
    halodb.whodd_sdg_content (
        whodd_sdg_content_id
    );

