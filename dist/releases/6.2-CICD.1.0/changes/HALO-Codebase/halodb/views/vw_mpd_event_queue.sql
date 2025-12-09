-- liquibase formatted sql
-- changeset HALODB:1764329932325 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mpd_event_queue.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mpd_event_queue.sql:null:feed7ab318b7cee585198f8924dbbaea845bdd62:create

create or replace force editionable view halodb.vw_mpd_event_queue (
    mpd_event_queue_id,
    mpd_message_id,
    job_sql,
    added_date,
    start_date,
    end_date,
    status,
    result_code,
    result_msg
) as
    select
        mpd_event_queue_id,
        mpd_message_id,
        job_sql,
        added_date,
        start_date,
        end_date,
        status,
        result_code,
        result_msg
    from
        halodb.mpd_event_queue
    where
        entity_id = 1
        or entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

