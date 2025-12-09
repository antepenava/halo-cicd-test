create or replace force editionable view interface_datamart.vw_lk_mir_nomenclature_system (
    nomenclature_system_id,
    nomenclature_system_name,
    last_modified_date
) as
    select
        lv_numval1                         nomenclature_system_id,
        lv_charval1                        nomenclature_system_name,
        nvl(lv_lastchanged, lv_createtime) last_modified_date
    from
        halodb.vw_gom_lv lk
    where
        lv_refid = 162;


-- sqlcl_snapshot {"hash":"1e38962b9bc5b537e46e05bb98ad885b462f50ba","type":"VIEW","name":"VW_LK_MIR_NOMENCLATURE_SYSTEM","schemaName":"INTERFACE_DATAMART","sxml":""}