create or replace force editionable view halo.vw_lk_org_name_suffix (
    lk_org_name_suffix_id,
    lk_org_name_suffix_token
) as
    select
        lv_numval1  lk_org_name_suffix_id,
        lv_charval1 lk_org_name_suffix_token
    from
        halo.gom_lv lk
    where
        lk.lv_refid = 100600;


-- sqlcl_snapshot {"hash":"04ce27e15689df9cd8d1c521474b627195c9d23a","type":"VIEW","name":"VW_LK_ORG_NAME_SUFFIX","schemaName":"HALO","sxml":""}