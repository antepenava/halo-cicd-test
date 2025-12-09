create or replace force editionable view halo.vw_lk_mir_num_based_on (
    num_based_on_id,
    num_based_on_desc,
    last_modified
) as
    select
        lv_numval1                         num_based_on_id,
        lv_charval1                        num_based_on_desc,
        nvl(lv_lastchanged, lv_createtime) last_modified
    from
        halo.gom_lv lk
    where
        lk.lv_refid = 184;


-- sqlcl_snapshot {"hash":"68a40fba0f24d31b8fbdc667a04e2c252e485d27","type":"VIEW","name":"VW_LK_MIR_NUM_BASED_ON","schemaName":"HALO","sxml":""}