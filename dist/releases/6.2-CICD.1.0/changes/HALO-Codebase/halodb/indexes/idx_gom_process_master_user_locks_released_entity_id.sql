-- liquibase formatted sql
-- changeset HALODB:1764329137323 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_master_user_locks_released_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_master_user_locks_released_entity_id.sql:null:c96c096ed377cbf23441beb9d47ec6a0b17e1fd5:create

create index halodb.idx_gom_process_master_user_locks_released_entity_id on
    halodb.gom_process_master_user_locks_released (
        entity_id
    );

