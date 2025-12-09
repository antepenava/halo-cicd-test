-- liquibase formatted sql
-- changeset HALODB:1764329286295 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_scope_lx_cd_whodd_sdg_new_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_scope_lx_cd_whodd_sdg_new_version_id_e.sql:null:1c660fbb09f720df889d05c4f3b046c1eef914c1:create

create index halodb.idx_whodd_sdg_scope_lx_cd_whodd_sdg_new_version_id_e on
    halodb.whodd_sdg_scope_lx_cd (
        whodd_sdg_new_version_id,
        entity_id
    );

