-- liquibase formatted sql
-- changeset HALODB:1764329667949 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_process_master_user_locks.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_process_master_user_locks.sql:null:43d0694feb623f7160d67294e68fb90c392e507a:create

create table halodb.gom_process_master_user_locks (
    lock_timestamp                   timestamp(6),
    release_timestamp                timestamp(6),
    user_login_id                    varchar2(255 char),
    master_id                        number,
    revision                         number,
    entity_id                        number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    session_id                       number,
    gom_process_master_user_locks_id number default ( halo.seq_gom_process_master_user_locks_pk.nextval ) not null enable
)
    parallel;

create index halodb.gom_process_master_ul_idx1 on
    halodb.gom_process_master_user_locks (
        master_id,
        revision
    );

alter table halodb.gom_process_master_user_locks
    add constraint gom_process_master_user_locks_master_id_nn check ( master_id is not null ) enable;

alter table halodb.gom_process_master_user_locks
    add constraint gom_process_master_user_locks_master_id_rev_u
        unique ( master_id,
                 revision )
            using index halodb.gom_process_master_ul_idx1 enable;

alter table halodb.gom_process_master_user_locks
    add constraint gom_process_master_user_locks_revision_nn check ( revision is not null ) enable;

