create or replace force editionable view interface_datamart.vw_lk_mir_yesno_type (
    yesno_type_id,
    yesno_type_code,
    yesno_type_name,
    last_modified_date
) as
    select
        lv_numval1                         yesno_type_id,
        lv_charval2                        yesno_type_code,
        lv_charval1                        yesno_type_name,
        nvl(lv_lastchanged, lv_createtime) last_modified_date
    from
        halodb.vw_gom_lv lk
    where
        lk.lv_refid = 179;


-- sqlcl_snapshot {"hash":"63f142ab73e179b2f16384946623ec5e6cc1538c","type":"VIEW","name":"VW_LK_MIR_YESNO_TYPE","schemaName":"INTERFACE_DATAMART","sxml":""}