create or replace force editionable view halo.vw_lk_mir_yesnodontknow_type (
    yesnodontknow_type_id,
    yesnodontknow_type_code,
    yesnodontknow_type_name,
    last_modified
) as
    select
        lv_numval1                         yesnodontknow_type_id,
        lv_charval2                        yesnodontknow_type_code,
        lv_charval1                        yesnodontknow_type_name,
        nvl(lv_lastchanged, lv_createtime) last_modified
    from
        halo.gom_lv lk
    where
        lk.lv_refid = 180;


-- sqlcl_snapshot {"hash":"f60f5f05933effd4cfe69a7a8aa762b2b8254d2f","type":"VIEW","name":"VW_LK_MIR_YESNODONTKNOW_TYPE","schemaName":"HALO","sxml":""}