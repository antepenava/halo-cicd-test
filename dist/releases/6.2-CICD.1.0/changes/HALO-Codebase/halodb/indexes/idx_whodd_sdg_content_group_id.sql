-- liquibase formatted sql
-- changeset HALODB:1764329285433 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_content_group_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_content_group_id.sql:null:1c8b8772e250379f60b8c0ed5f79bd7c69c0703b:create

create index halodb.idx_whodd_sdg_content_group_id on
    halodb.whodd_sdg_content (
        group_id
    );

