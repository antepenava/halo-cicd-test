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


-- sqlcl_snapshot {"hash":"feed7ab318b7cee585198f8924dbbaea845bdd62","type":"VIEW","name":"VW_MPD_EVENT_QUEUE","schemaName":"HALODB","sxml":""}