-- liquibase formatted sql
-- changeset HALODB:1764329286232 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_scope_lx_cd_type_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_scope_lx_cd_type_e.sql:null:eae3302aa7edd6f66cca06e03a0adcb65c55ba79:create

create index halodb.idx_whodd_sdg_scope_lx_cd_type_e on
    halodb.whodd_sdg_scope_lx_cd (
        cd_type,
        entity_id
    );

