-- liquibase formatted sql
-- changeset HALODB:1764329668124 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_process_master_user_locks_released.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_process_master_user_locks_released.sql:null:c99a641c0a6da835377c47a35ac7f26622275f47:create

create table halodb.gom_process_master_user_locks_released (
    lock_timestamp                            timestamp(6),
    release_timestamp                         timestamp(6),
    user_login_id                             varchar2(255 char),
    master_id                                 number,
    revision                                  number,
    entity_id                                 number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    session_id                                number,
    gom_process_master_user_locks_released_id number default ( halo.seq_gom_process_master_user_locks_released_pk.nextval ) not null enable
)
    parallel;

alter table halodb.gom_process_master_user_locks_released
    add constraint gom_process_master_user_locks_released_master_id_nn check ( master_id is not null ) enable;

alter table halodb.gom_process_master_user_locks_released
    add constraint gom_process_master_user_locks_released_revision_nn check ( revision is not null ) enable;

