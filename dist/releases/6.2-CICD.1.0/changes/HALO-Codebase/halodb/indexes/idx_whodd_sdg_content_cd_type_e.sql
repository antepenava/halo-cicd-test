-- liquibase formatted sql
-- changeset HALODB:1764329285241 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_content_cd_type_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_content_cd_type_e.sql:null:da7494f4e7d4113f2ff26e74860916b977f9b5e9:create

create index halodb.idx_whodd_sdg_content_cd_type_e on
    halodb.whodd_sdg_content_cd (
        cd_type,
        entity_id
    );

