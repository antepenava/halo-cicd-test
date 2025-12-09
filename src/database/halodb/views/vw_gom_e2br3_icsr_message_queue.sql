create or replace force editionable view halodb.vw_gom_e2br3_icsr_message_queue (
    error_timestamp,
    json_data,
    entity_id
) as
    select
        error_timestamp,
        json_data,
        src.entity_id
    from
        halodb.gom_e2br3_icsr_message_queue src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"0c7a31a87c2f14fb53f98b6b08cdd124358fab34","type":"VIEW","name":"VW_GOM_E2BR3_ICSR_MESSAGE_QUEUE","schemaName":"HALODB","sxml":""}