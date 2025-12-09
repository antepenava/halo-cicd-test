-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329987528 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_event_queue.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_event_queue.sql:null:9b83ec02f5e4d30920e4f431c4cda05d3afc82bc:create

create or replace force editionable view interface_datamart.vw_mpd_event_queue (
    mpd_event_queue_id,
    mpd_message_id,
    added_date,
    end_date,
    job_sql,
    result_code,
    result_msg,
    start_date,
    status,
    source_rowid
) as
    select
        src.mpd_event_queue_id,
        src.mpd_message_id,
        src.added_date,
        src.end_date,
        src.job_sql,
        src.result_code,
        src.result_msg,
        src.start_date,
        src.status,
        src.rowid as source_rowid
    from
        halodb.vw_mpd_event_queue src;

