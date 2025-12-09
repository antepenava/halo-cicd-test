create or replace force editionable view halo.vw_lk_mir_mfr_inv_code_choice (
    lk_mir_mfr_inv_code_choice_id,
    code_choice_name,
    last_modified
) as
    select
        lv_numval1                         lk_mir_mfr_inv_code_choice_id,
        lv_charval1                        code_choice_name,
        nvl(lv_lastchanged, lv_createtime) last_modified
    from
        halo.gom_lv lk
    where
        lv_refid = 175;


-- sqlcl_snapshot {"hash":"c3534dacad2f6cdede57e7950a2a41fc70186a22","type":"VIEW","name":"VW_LK_MIR_MFR_INV_CODE_CHOICE","schemaName":"HALO","sxml":""}