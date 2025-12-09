create or replace force editionable view interface_datamart.vw_lk_org_name_suffix (
    lk_org_name_suffix_id,
    org_name_suffix_token,
    last_modified_date
) as
    select
        lk.lv_numval1     as lk_org_name_suffix_id,
        lk.lv_charval1    as org_name_suffix_token,
        lk.lv_lastchanged as last_modified_date
    from
        halodb.vw_gom_lv lk
    where
        lk.lv_refid = 100600;


-- sqlcl_snapshot {"hash":"0060fd829580b484bb5374fdc3c4e03c50d1ca3b","type":"VIEW","name":"VW_LK_ORG_NAME_SUFFIX","schemaName":"INTERFACE_DATAMART","sxml":""}