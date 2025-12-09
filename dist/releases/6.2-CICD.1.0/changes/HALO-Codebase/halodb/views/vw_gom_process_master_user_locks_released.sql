-- liquibase formatted sql
-- changeset HALODB:1764329904903 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_process_master_user_locks_released.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_process_master_user_locks_released.sql:null:f39bd052d58ae6e5415c571065167d27b7e29d02:create

create or replace force editionable view halodb.vw_gom_process_master_user_locks_released (
    gom_process_master_user_locks_released_id,
    master_id,
    revision,
    lock_timestamp,
    release_timestamp,
    user_login_id,
    session_id,
    entity_id
) as
    select
        src.gom_process_master_user_locks_released_id,
        src.master_id,
        src.revision,
        src.lock_timestamp,
        src.release_timestamp,
        src.user_login_id,
        src.session_id,
        src.entity_id
    from
        halodb.gom_process_master_user_locks_released src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

