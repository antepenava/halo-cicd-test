create or replace force editionable view halodb.vw_lk_org_type_int (
    pk,
    org_type_id,
    org_type_name,
    factory_flag
) as
    select
        lk.lv_id         as pk,
        lk.lv_numval1    as org_type_id,
        lk.lv_charval1   as org_type_name,
        lk.lv_is_factory as factory_flag
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 10
        and lk.lv_numval2 = 83
        and lk.entity_id = 1;


-- sqlcl_snapshot {"hash":"5b3bb4ce1ebea0491f5954478bcc324d3b2eab3f","type":"VIEW","name":"VW_LK_ORG_TYPE_INT","schemaName":"HALODB","sxml":""}