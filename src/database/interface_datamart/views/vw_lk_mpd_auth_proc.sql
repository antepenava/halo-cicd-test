create or replace force editionable view interface_datamart.vw_lk_mpd_auth_proc (
    id,
    code,
    description
) as
    select
        src.id,
        src.code,
        src.description
   --SRC.TODO
   --SRC.LAST_MODIFIED_DATE
    from
        halodb.vw_lk_mpd_auth_proc src;


-- sqlcl_snapshot {"hash":"047adf75bf76e9b7d0a64f356d381c82037c0713","type":"VIEW","name":"VW_LK_MPD_AUTH_PROC","schemaName":"INTERFACE_DATAMART","sxml":""}