create or replace force editionable view interface_datamart.vw_lk_mir_mfr_inv_code_choice (
    mfr_inv_code_choice_id,
    mfr_inv_code_choice_name,
    last_modified_date
) as
    select
        lv_numval1                         mfr_inv_code_choice_id,
        lv_charval1                        mfr_inv_code_choice_name,
        nvl(lv_lastchanged, lv_createtime) last_modified_date
    from
        halodb.vw_gom_lv lk
    where
        lv_refid = 175;


-- sqlcl_snapshot {"hash":"65cb3b9adfdff9f3a6784513e8a65d2c86ec712d","type":"VIEW","name":"VW_LK_MIR_MFR_INV_CODE_CHOICE","schemaName":"INTERFACE_DATAMART","sxml":""}