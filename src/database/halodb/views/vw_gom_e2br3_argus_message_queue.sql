create or replace force editionable view halodb.vw_gom_e2br3_argus_message_queue (
    error_timestamp,
    json_data,
    entity_id
) as
    select
        error_timestamp,
        json_data,
        entity_id
    from
        halodb.gom_e2br3_argus_message_queue src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"f88e3c75efbefbe4d07ecaa0f94fcbfb077c771d","type":"VIEW","name":"VW_GOM_E2BR3_ARGUS_MESSAGE_QUEUE","schemaName":"HALODB","sxml":""}