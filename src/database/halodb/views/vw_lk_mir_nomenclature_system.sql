create or replace force editionable view halodb.vw_lk_mir_nomenclature_system (
    lk_mir_nom_code_sys_id,
    code,
    description,
    todo
) as
    select
        lv_numval1  lk_mir_nom_code_sys_id,
        lv_charval2 code,
        lv_charval1 description,
        lv_numval2  todo
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 162
        and lk.entity_id = 1;


-- sqlcl_snapshot {"hash":"da8d5759553050844876722f5c831ba15823318d","type":"VIEW","name":"VW_LK_MIR_NOMENCLATURE_SYSTEM","schemaName":"HALODB","sxml":""}