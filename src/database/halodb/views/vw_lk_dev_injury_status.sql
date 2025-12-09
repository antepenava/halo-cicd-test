create or replace force editionable view halodb.vw_lk_dev_injury_status (
    injury_status_id,
    injury_status_name,
    last_modified
) as
    select
        lk.lv_numval1                            as injury_status_id,
        lk.lv_charval1                           as injury_status_name,
        nvl(lk.lv_lastchanged, lk.lv_createtime) as last_modified
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 181
        and lk.entity_id = 1;


-- sqlcl_snapshot {"hash":"1e864045a6ca3bd557dd92c383a6a1a37b341734","type":"VIEW","name":"VW_LK_DEV_INJURY_STATUS","schemaName":"HALODB","sxml":""}