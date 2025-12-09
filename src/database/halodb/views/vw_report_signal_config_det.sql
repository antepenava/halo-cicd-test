create or replace force editionable view halodb.vw_report_signal_config_det (
    parameter,
    value,
    entity_id
) as
    select
        parameter,
        value,
        entity_id
    from
        halodb.report_signal_config_det src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"4fb55d3d7b109f8ed6a7e08dc2d72b26ed1de87c","type":"VIEW","name":"VW_REPORT_SIGNAL_CONFIG_DET","schemaName":"HALODB","sxml":""}