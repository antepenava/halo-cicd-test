create or replace force editionable view halo.vw_lk_org_type_int (
    pk,
    org_type_id,
    org_type_name,
    factory_flag
) as
    select
        lv_id         pk,
        lv_numval1    org_type_id,
        lv_charval1   org_type_name,
        lv_is_factory factory_flag
    from
        halo.gom_lv
    where
            lv_refid = 10
        and lv_numval2 = 83;


-- sqlcl_snapshot {"hash":"d222deaa7a7dd76dd9325b05407b47ec24076bd0","type":"VIEW","name":"VW_LK_ORG_TYPE_INT","schemaName":"HALO","sxml":""}