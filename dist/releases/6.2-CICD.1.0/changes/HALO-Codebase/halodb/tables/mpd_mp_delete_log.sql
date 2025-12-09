-- liquibase formatted sql
-- changeset HALODB:1764329705870 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mpd_mp_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/mpd_mp_delete_log.sql:null:2c4ebf998244b7c17289e00fc61ae9a41e444b1e:create

create table halodb.mpd_mp_delete_log (
    deleted_rowid     varchar2(20 char),
    deleted_by        varchar2(60 char),
    session_id        varchar2(20 char),
    deleted_timestamp timestamp(6),
    entity_id         number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    pk                number default ( halo.seq_mpd_mp_delete_log_pk.nextval ) not null enable,
    mpd_mp_id         number not null enable
)
    parallel;

alter table halodb.mpd_mp_delete_log
    add constraint mpd_mp_delete_log_deleted_rowid_nn check ( deleted_rowid is not null ) enable;

