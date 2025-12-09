-- liquibase formatted sql
-- changeset HALODB:1764329286364 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_scope_lx_cd_whodd_sdg_old_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_scope_lx_cd_whodd_sdg_old_version_id_e.sql:null:f9bcb0af099c3e399f4ad0b9b53823f7d1e8f556:create

create index halodb.idx_whodd_sdg_scope_lx_cd_whodd_sdg_old_version_id_e on
    halodb.whodd_sdg_scope_lx_cd (
        whodd_sdg_old_version_id,
        entity_id
    );

