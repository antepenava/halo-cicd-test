create or replace force editionable view halo.vw_lk_mir_similar_variant (
    similar_variant_id,
    similar_variant_desc,
    last_modified
) as
    select
        lv_numval1                         similar_variant_id,
        lv_charval1                        similar_variant_desc,
        nvl(lv_lastchanged, lv_createtime) last_modified
    from
        halo.gom_lv lk
    where
        lk.lv_refid = 183;


-- sqlcl_snapshot {"hash":"742009a8ab6e6951feeedaf8d8403c34660b7f7a","type":"VIEW","name":"VW_LK_MIR_SIMILAR_VARIANT","schemaName":"HALO","sxml":""}