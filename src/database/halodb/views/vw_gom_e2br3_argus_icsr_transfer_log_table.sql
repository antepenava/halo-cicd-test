create or replace force editionable view halodb.vw_gom_e2br3_argus_icsr_transfer_log_table (
    error_timestamp,
    message,
    text,
    entity_id
) as
    select
        src.error_timestamp,
        src.message,
        src.text,
        src.entity_id
    from
        halodb.gom_e2br3_argus_icsr_transfer_log_table src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"4075bd568460551c8905e9bd3be395d06f3b36e5","type":"VIEW","name":"VW_GOM_E2BR3_ARGUS_ICSR_TRANSFER_LOG_TABLE","schemaName":"HALODB","sxml":""}