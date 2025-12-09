-- liquibase formatted sql
-- changeset HALODB:1764329285049 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_content_cd_group_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_content_cd_group_id_e.sql:null:096f042de4551880fb92d994ce11823a503a6de0:create

create index halodb.idx_whodd_sdg_content_cd_group_id_e on
    halodb.whodd_sdg_content_cd (
        group_id,
        entity_id
    );

