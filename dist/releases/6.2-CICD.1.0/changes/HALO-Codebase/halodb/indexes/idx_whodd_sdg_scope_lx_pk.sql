-- liquibase formatted sql
-- changeset HALODB:1764329286562 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_scope_lx_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_scope_lx_pk.sql:null:b1ac4dceb87708e1e9243187759c1a9626c58265:create

create unique index halodb.idx_whodd_sdg_scope_lx_pk on
    halodb.whodd_sdg_scope_lx (
        whodd_sdg_scope_lx_id
    );

