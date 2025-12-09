create or replace force editionable view interface_datamart.vw_lk_org_type_ext (
    lk_org_type_ext_id,
    org_type_id,
    org_type_name,
    factory_flag,
    last_modified_date
) as
    select
        lk.lv_id          as lk_org_type_ext_id,
        lk.lv_numval1     as org_type_id,
        lk.lv_charval1    as org_type_name,
        lk.lv_is_factory  as factory_flag,
        lk.lv_lastchanged as last_modified_date
    from
        halodb.vw_gom_lv lk
    where
            lv_refid = 10
        and lv_numval2 = 1282;


-- sqlcl_snapshot {"hash":"61d62a653e046426b0899b8fe19aaa1a5b0f7939","type":"VIEW","name":"VW_LK_ORG_TYPE_EXT","schemaName":"INTERFACE_DATAMART","sxml":""}