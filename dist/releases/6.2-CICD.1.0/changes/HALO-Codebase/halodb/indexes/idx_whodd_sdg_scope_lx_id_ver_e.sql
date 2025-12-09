-- liquibase formatted sql
-- changeset HALODB:1764329286429 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_scope_lx_id_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_scope_lx_id_ver_e.sql:null:d26b75d0a0216efaafe6f6f00e82008e5462417a:create

create unique index halodb.idx_whodd_sdg_scope_lx_id_ver_e on
    halodb.whodd_sdg_scope_lx (
        scope_lx_id,
        whodd_sdg_version_id,
        entity_id
    );

