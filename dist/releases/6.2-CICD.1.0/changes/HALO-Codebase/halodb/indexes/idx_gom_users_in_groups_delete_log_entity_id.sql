-- liquibase formatted sql
-- changeset HALODB:1764329146945 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_users_in_groups_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_users_in_groups_delete_log_entity_id.sql:null:b483ef8d62626df04f8c7b1538944076227c74e0:create

create index halodb.idx_gom_users_in_groups_delete_log_entity_id on
    halodb.gom_users_in_groups_delete_log (
        entity_id
    );

