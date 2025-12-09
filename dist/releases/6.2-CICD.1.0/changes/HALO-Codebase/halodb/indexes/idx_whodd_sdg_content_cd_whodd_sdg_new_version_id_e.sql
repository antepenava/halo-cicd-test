-- liquibase formatted sql
-- changeset HALODB:1764329285307 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_content_cd_whodd_sdg_new_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_content_cd_whodd_sdg_new_version_id_e.sql:null:eccedaeb8569bb55c38e8b65df718cf9a1f5ceb4:create

create index halodb.idx_whodd_sdg_content_cd_whodd_sdg_new_version_id_e on
    halodb.whodd_sdg_content_cd (
        whodd_sdg_new_version_id,
        entity_id
    );

