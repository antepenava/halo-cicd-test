create or replace force editionable view halo.vw_lk_mir_nomenclature_system (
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
        halo.gom_lv lk
    where
        lk.lv_refid = 162;


-- sqlcl_snapshot {"hash":"5e209cf77f112d0656e749616ecd594b1d79833a","type":"VIEW","name":"VW_LK_MIR_NOMENCLATURE_SYSTEM","schemaName":"HALO","sxml":""}