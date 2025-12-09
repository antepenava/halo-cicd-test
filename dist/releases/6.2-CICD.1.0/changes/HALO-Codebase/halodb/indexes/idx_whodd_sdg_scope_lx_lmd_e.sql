-- liquibase formatted sql
-- changeset HALODB:1764329286495 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_scope_lx_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_scope_lx_lmd_e.sql:null:1b8ba321838bd9e12322adca61c175d758cd30a2:create

create index halodb.idx_whodd_sdg_scope_lx_lmd_e on
    halodb.whodd_sdg_scope_lx (
        last_modified_date,
        entity_id
    );

