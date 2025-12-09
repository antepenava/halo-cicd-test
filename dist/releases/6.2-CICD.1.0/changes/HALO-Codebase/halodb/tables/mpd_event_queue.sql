-- liquibase formatted sql
-- changeset HALODB:1764329704917 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mpd_event_queue.sql
-- sqlcl_snapshot src/database/halodb/tables/mpd_event_queue.sql:null:6e73e2961e5e41d0d7aaf5dadeb895e66bca92bf:create

create table halodb.mpd_event_queue (
    mpd_event_queue_id number default ( halo.seq_mpd_event_queue.nextval ) not null enable,
    mpd_message_id     number,
    job_sql            varchar2(4000 char) not null enable,
    added_date         timestamp(6) not null enable,
    start_date         timestamp(6),
    end_date           timestamp(6),
    status             varchar2(5 char) not null enable,
    result_code        number,
    result_msg         varchar2(4000 char),
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    )
)
    parallel;

