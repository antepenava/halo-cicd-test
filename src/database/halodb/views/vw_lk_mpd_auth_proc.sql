create or replace force editionable view halodb.vw_lk_mpd_auth_proc (
    id,
    code,
    description,
    cap_flag
) as
    select
        lk.lv_numval1  as id,
        lk.lv_charval2 as code,
        lk.lv_charval1 as description,
        lk.lv_numval2  as cap_flag
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 166596
        and lk.entity_id = 1;


-- sqlcl_snapshot {"hash":"a072363ccfc05ab042a371d67059a4e5a4e13b7c","type":"VIEW","name":"VW_LK_MPD_AUTH_PROC","schemaName":"HALODB","sxml":""}