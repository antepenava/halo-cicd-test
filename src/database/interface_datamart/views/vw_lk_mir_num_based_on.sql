create or replace force editionable view interface_datamart.vw_lk_mir_num_based_on (
    num_based_on_id,
    num_based_on_desc,
    last_modified_date
) as
    select
        lv_numval1                         num_based_on_id,
        lv_charval1                        num_based_on_desc,
        nvl(lv_lastchanged, lv_createtime) last_modified_date
    from
        halodb.vw_gom_lv lk
    where
        lk.lv_refid = 184;


-- sqlcl_snapshot {"hash":"6748b787d5a03be6dc7dd5f03b8dc3195b684cf7","type":"VIEW","name":"VW_LK_MIR_NUM_BASED_ON","schemaName":"INTERFACE_DATAMART","sxml":""}