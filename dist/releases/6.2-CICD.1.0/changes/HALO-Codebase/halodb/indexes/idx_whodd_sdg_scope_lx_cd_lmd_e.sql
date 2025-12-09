-- liquibase formatted sql
-- changeset HALODB:1764329286099 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_scope_lx_cd_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_scope_lx_cd_lmd_e.sql:null:aede15dbcc7fc6e964bbdf7b82cd4839b9eeb062:create

create index halodb.idx_whodd_sdg_scope_lx_cd_lmd_e on
    halodb.whodd_sdg_scope_lx_cd (
        last_modified_date,
        entity_id
    );

