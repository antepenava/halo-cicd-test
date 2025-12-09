create or replace force editionable view halo.vw_lk_org_type_ext (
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
        and lv_numval2 = 1282;


-- sqlcl_snapshot {"hash":"919a56d1716898c1fed18cca617b7f0ff685aa70","type":"VIEW","name":"VW_LK_ORG_TYPE_EXT","schemaName":"HALO","sxml":""}