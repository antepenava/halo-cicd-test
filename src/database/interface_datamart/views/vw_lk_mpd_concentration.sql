create or replace force editionable view interface_datamart.vw_lk_mpd_concentration (
    concentration_id,
    concentration_code,
    concentration_name,
    last_modified_date
) as
    select
        src.mpd_concentration_id   as concentration_id,
        src.mpd_concentration_code as concentration_code,
        src.mpd_concentration_name as concentration_name,
        src.last_modified_date     as last_modified_date
    from
        halodb.vw_lk_mpd_concentration src;


-- sqlcl_snapshot {"hash":"07dc37a0fba9b6dadab1760f8278a101c9097459","type":"VIEW","name":"VW_LK_MPD_CONCENTRATION","schemaName":"INTERFACE_DATAMART","sxml":""}