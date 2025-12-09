create or replace force editionable view halo.vw_lk_mir_patient_info_code_choice (
    lk_mir_patient_info_code_choice_id,
    code_choice_name,
    last_modified
) as
    select
        lv_numval1                         lk_mir_patient_info_code_choice_id,
        lv_charval1                        code_choice_name,
        nvl(lv_lastchanged, lv_createtime) last_modified
    from
        halo.gom_lv lk
    where
        lv_refid = 174;


-- sqlcl_snapshot {"hash":"b9555a05f2a1a897661bc409d6c91f87ec764bb6","type":"VIEW","name":"VW_LK_MIR_PATIENT_INFO_CODE_CHOICE","schemaName":"HALO","sxml":""}