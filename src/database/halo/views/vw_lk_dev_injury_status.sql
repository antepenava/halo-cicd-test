create or replace force editionable view halo.vw_lk_dev_injury_status (
    injury_status_id,
    injury_status_name,
    last_modified
) as
    select
        lv_numval1                         injury_status_id,
        lv_charval1                        injury_status_name,
        nvl(lv_lastchanged, lv_createtime) last_modified
    from
        halo.gom_lv lk
    where
            lk.lv_refid = 181
        and upper(lv_charval1) != 'NONE';


-- sqlcl_snapshot {"hash":"b2b47bde3a472757879c09ba2c1e4147d91bb1db","type":"VIEW","name":"VW_LK_DEV_INJURY_STATUS","schemaName":"HALO","sxml":""}