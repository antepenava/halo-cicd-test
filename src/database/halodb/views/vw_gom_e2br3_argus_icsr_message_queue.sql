create or replace force editionable view halodb.vw_gom_e2br3_argus_icsr_message_queue (
    error_timestamp,
    json_data,
    entity_id
) as
    select
        src.error_timestamp,
        src.json_data,
        src.entity_id
    from
        halodb.gom_e2br3_argus_icsr_message_queue src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"f90daaade77caa817ce98269e6416adece4ff817","type":"VIEW","name":"VW_GOM_E2BR3_ARGUS_ICSR_MESSAGE_QUEUE","schemaName":"HALODB","sxml":""}