-- liquibase formatted sql
-- changeset HALODB:1764329285174 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_content_cd_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_content_cd_lmd_e.sql:null:17f574200919dc5e69b0b30b99d559fb7d36bb07:create

create index halodb.idx_whodd_sdg_content_cd_lmd_e on
    halodb.whodd_sdg_content_cd (
        last_modified_date,
        entity_id
    );

