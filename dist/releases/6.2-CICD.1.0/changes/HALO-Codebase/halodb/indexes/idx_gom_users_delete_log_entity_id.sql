-- liquibase formatted sql
-- changeset HALODB:1764329146549 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_users_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_users_delete_log_entity_id.sql:null:8decab028cb3edeb079cdb54bb302775f51ebd34:create

create index halodb.idx_gom_users_delete_log_entity_id on
    halodb.gom_users_delete_log (
        entity_id
    );

