-- liquibase formatted sql
-- changeset HALODB:1764329137268 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_master_user_locks_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_master_user_locks_entity_id.sql:null:2411e0797d958da8257eeae11b0b48a0dd39c7a9:create

create index halodb.idx_gom_process_master_user_locks_entity_id on
    halodb.gom_process_master_user_locks (
        entity_id
    );

