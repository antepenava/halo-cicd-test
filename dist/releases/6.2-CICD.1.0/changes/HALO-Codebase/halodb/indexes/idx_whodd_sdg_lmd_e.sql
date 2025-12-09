-- liquibase formatted sql
-- changeset HALODB:1764329285814 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_lmd_e.sql:null:e6f48455da8df2e794f9670239e75c6cc479e88c:create

create index halodb.idx_whodd_sdg_lmd_e on
    halodb.whodd_sdg (
        last_modified_date,
        entity_id
    );

