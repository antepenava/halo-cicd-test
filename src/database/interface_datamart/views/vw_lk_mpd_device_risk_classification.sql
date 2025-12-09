create or replace force editionable view interface_datamart.vw_lk_mpd_device_risk_classification (
    pk,
    code,
    description,
    last_modified_date
) as
    select
        src.pk,
        src.code,
        src.description,
        src.last_modified_date
    from
        halodb.vw_lk_mpd_device_risk_classification src;


-- sqlcl_snapshot {"hash":"cc239662417b6e9e0b4023c02385e742b3759d9f","type":"VIEW","name":"VW_LK_MPD_DEVICE_RISK_CLASSIFICATION","schemaName":"INTERFACE_DATAMART","sxml":""}