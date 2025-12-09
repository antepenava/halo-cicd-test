create or replace force editionable view halodb.vw_lk_mir_status_reporter (
    status_reporter_id,
    status_reporter,
    last_modified
) as
    select
        lk.lv_numval1                            as status_reporter_id,
        lk.lv_charval1                           as status_reporter,
        nvl(lk.lv_lastchanged, lk.lv_createtime) as last_modified
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 178
        and lk.entity_id = 1;


-- sqlcl_snapshot {"hash":"fb6b2b4e8f021990fcd759c01a460e6e0ec7944b","type":"VIEW","name":"VW_LK_MIR_STATUS_REPORTER","schemaName":"HALODB","sxml":""}