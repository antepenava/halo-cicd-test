-- liquibase formatted sql
-- changeset HALODB:1764329286168 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_scope_lx_cd_scope_lx_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_scope_lx_cd_scope_lx_id_e.sql:null:fc0521fe66c3a42e7217c4ef6069f1a7d6c7bcb6:create

create index halodb.idx_whodd_sdg_scope_lx_cd_scope_lx_id_e on
    halodb.whodd_sdg_scope_lx_cd (
        scope_lx_id,
        entity_id
    );

