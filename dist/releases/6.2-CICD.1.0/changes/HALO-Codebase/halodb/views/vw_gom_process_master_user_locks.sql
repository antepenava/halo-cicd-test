-- liquibase formatted sql
-- changeset HALODB:1764329904840 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_process_master_user_locks.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_process_master_user_locks.sql:null:7f5983f1e694a8d7bb16b6dafadd66654774913f:create

create or replace force editionable view halodb.vw_gom_process_master_user_locks (
    gom_process_master_user_locks_id,
    master_id,
    revision,
    lock_timestamp,
    release_timestamp,
    user_login_id,
    session_id,
    entity_id
) as
    select
        gom_process_master_user_locks_id,
        master_id,
        revision,
        lock_timestamp,
        release_timestamp,
        user_login_id,
        session_id,
        src.entity_id
    from
        halodb.gom_process_master_user_locks src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

