-- liquibase formatted sql
-- changeset HALODB:1764329259776 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_manufacturers_cd_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_manufacturers_cd_lmd_e.sql:null:3242f58aaa0ba2239512e29b2aabb0f8b84467ad:create

create index halodb.idx_whodd_b_manufacturers_cd_lmd_e on
    halodb.whodd_b_manufacturers_cd (
        last_modified_date,
        entity_id
    );

