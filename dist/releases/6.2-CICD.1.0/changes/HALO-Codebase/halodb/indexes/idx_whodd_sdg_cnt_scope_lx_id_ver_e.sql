-- liquibase formatted sql
-- changeset HALODB:1764329284924 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_cnt_scope_lx_id_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_cnt_scope_lx_id_ver_e.sql:null:c74bf32cc4bdd3e09f32d4c1cc23efd8021cd0cf:create

create index halodb.idx_whodd_sdg_cnt_scope_lx_id_ver_e on
    halodb.whodd_sdg_content (
        scope_lx_id,
        whodd_sdg_version_id,
        entity_id
    );

