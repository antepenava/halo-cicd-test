create or replace force editionable view halodb.vw_lk_mir_reporter_type (
    lk_mir_reporter_type_id,
    reporter_type_name,
    last_modified
) as
    select
        lk.lv_numval1                            as lk_mir_reporter_type_id,
        lk.lv_charval1                           as reporter_type_name,
        nvl(lk.lv_lastchanged, lk.lv_createtime) as last_modified
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 173
        and lk.entity_id = 1;


-- sqlcl_snapshot {"hash":"0b037eadc333ce298cbac9de791577e4c1ef2cd9","type":"VIEW","name":"VW_LK_MIR_REPORTER_TYPE","schemaName":"HALODB","sxml":""}