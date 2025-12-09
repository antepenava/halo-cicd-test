create or replace force editionable view halo.vw_lk_mir_yesno_type (
    yesno_type_id,
    yesno_type_code,
    yesno_type_name,
    last_modified
) as
    select
        lv_numval1                         yesno_type_id,
        lv_charval2                        yesno_type_code,
        lv_charval1                        yesno_type_name,
        nvl(lv_lastchanged, lv_createtime) last_modified
    from
        halo.gom_lv lk
    where
        lk.lv_refid = 179;


-- sqlcl_snapshot {"hash":"479a053953b0a0591674f07a7089732a161226bb","type":"VIEW","name":"VW_LK_MIR_YESNO_TYPE","schemaName":"HALO","sxml":""}