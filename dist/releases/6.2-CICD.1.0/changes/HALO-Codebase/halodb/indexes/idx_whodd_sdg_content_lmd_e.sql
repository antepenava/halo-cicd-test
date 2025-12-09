-- liquibase formatted sql
-- changeset HALODB:1764329285495 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_content_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_content_lmd_e.sql:null:df8b622cfad9f92f753c3e45964c000e2728894d:create

create index halodb.idx_whodd_sdg_content_lmd_e on
    halodb.whodd_sdg_content (
        last_modified_date,
        entity_id
    );

