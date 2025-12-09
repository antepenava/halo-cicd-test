-- liquibase formatted sql
-- changeset HALODB:1764329285371 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_content_cd_whodd_sdg_old_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_content_cd_whodd_sdg_old_version_id_e.sql:null:736b4c5adc6c7cc392f1867d36e983ea5b22ad4d:create

create index halodb.idx_whodd_sdg_content_cd_whodd_sdg_old_version_id_e on
    halodb.whodd_sdg_content_cd (
        whodd_sdg_old_version_id,
        entity_id
    );

