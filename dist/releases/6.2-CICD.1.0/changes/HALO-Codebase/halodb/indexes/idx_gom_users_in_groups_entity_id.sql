-- liquibase formatted sql
-- changeset HALODB:1764329147071 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_users_in_groups_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_users_in_groups_entity_id.sql:null:9b23926d58c8edfaacd7bbffae3d1da8d00a97bc:create

create index halodb.idx_gom_users_in_groups_entity_id on
    halodb.gom_users_in_groups (
        entity_id
    );

