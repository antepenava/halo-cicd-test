create or replace force editionable view halo.vw_lk_mir_gender (
    gender_id,
    gender_name,
    last_modified
) as
    select
        lv_numval1                         gender_id,
        lv_charval1                        gender_name,
        nvl(lv_lastchanged, lv_createtime) last_modified
    from
        halo.gom_lv lk
    where
        lk.lv_refid = 185;


-- sqlcl_snapshot {"hash":"359e43bfc04b846a27135bb968a7d8d910ac53b0","type":"VIEW","name":"VW_LK_MIR_GENDER","schemaName":"HALO","sxml":""}