create or replace force editionable view interface_datamart.vw_lk_mpd_auth_status (
    auth_status_id,
    auth_status_code,
    auth_status_name,
    auth_status_valid_ma,
    last_modified_date
) as
    select
        src.lk_mpd_auth_status_id       auth_status_id,
        src.lk_mpd_auth_status_code     auth_status_code,
        src.lk_mpd_auth_status_name     auth_status_name,
        src.lk_mpd_auth_status_valid_ma auth_status_valid_ma,
        src.last_modified_date          last_modified_date
    from
        halodb.vw_lk_mpd_auth_status src;


-- sqlcl_snapshot {"hash":"3e90f496aa3d129f6d91ac3bcc4fa6fa43d04349","type":"VIEW","name":"VW_LK_MPD_AUTH_STATUS","schemaName":"INTERFACE_DATAMART","sxml":""}