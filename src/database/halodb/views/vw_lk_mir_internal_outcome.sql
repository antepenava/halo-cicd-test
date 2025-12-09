create or replace force editionable view halodb.vw_lk_mir_internal_outcome (
    internal_outcome_id,
    internal_outcome_desc,
    last_modified
) as
    select
        lk.lv_numval1                            as internal_outcome_id,
        lk.lv_charval1                           as internal_outcome_desc,
        nvl(lk.lv_lastchanged, lk.lv_createtime) as last_modified
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 172
        and lk.entity_id = 1;


-- sqlcl_snapshot {"hash":"082a2217ed82b25479b9f469840fb899bf5b9cf9","type":"VIEW","name":"VW_LK_MIR_INTERNAL_OUTCOME","schemaName":"HALODB","sxml":""}