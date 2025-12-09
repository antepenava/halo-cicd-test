create or replace force editionable view interface_datamart.vw_lk_mpd_auth_type (
    auth_type_id,
    coding_scope,
    auth_type_code,
    auth_type_name,
    last_modified_date
) as
    select
        src.lk_mpd_auth_type_id           as auth_type_id,
        src.lk_mpd_auth_type_coding_scope as coding_scope,
        src.lk_mpd_auth_type_code         as auth_type_code,
        src.lk_mpd_auth_type_name         as auth_type_name,
        src.last_modified_date            as last_modified_date
    from
        halodb.vw_lk_mpd_auth_type src;


-- sqlcl_snapshot {"hash":"64b53ce37a13cf2c4627f2d4e79bbb5591902c2c","type":"VIEW","name":"VW_LK_MPD_AUTH_TYPE","schemaName":"INTERFACE_DATAMART","sxml":""}