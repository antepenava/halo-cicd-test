create or replace force editionable view interface_datamart.vw_lk_org_type_int (
    lk_org_type_int_id,
    org_type_id,
    org_type_name,
    factory_flag,
    last_modified_date
) as
    select
        lv_id          as lk_org_type_int_id,
        lv_numval1     as org_type_id,
        lv_charval1    as org_type_name,
        lv_is_factory  as factory_flag,
        lv_lastchanged as last_modified_date
    from
        halodb.vw_gom_lv
    where
            lv_refid = 10
        and lv_numval2 = 83;


-- sqlcl_snapshot {"hash":"6ffab1412f725956610e3659495f93c29f22277b","type":"VIEW","name":"VW_LK_ORG_TYPE_INT","schemaName":"INTERFACE_DATAMART","sxml":""}