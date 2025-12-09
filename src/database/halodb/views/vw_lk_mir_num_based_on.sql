create or replace force editionable view halodb.vw_lk_mir_num_based_on (
    num_based_on_id,
    num_based_on_desc,
    last_modified
) as
    select
        lk.lv_numval1                            as num_based_on_id,
        lk.lv_charval1                           as num_based_on_desc,
        nvl(lk.lv_lastchanged, lk.lv_createtime) as last_modified
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 184
        and lk.entity_id = 1;


-- sqlcl_snapshot {"hash":"d2746cfdb71b1929532f1e813bb7dbb7cee564a3","type":"VIEW","name":"VW_LK_MIR_NUM_BASED_ON","schemaName":"HALODB","sxml":""}