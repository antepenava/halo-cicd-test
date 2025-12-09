create or replace force editionable view halo.gom_list_value_names (
    listname,
    listid
) as
    select
        lv_charval1 listname,
        lv_numval1  listid
    from
        gom_lv
    where
        lv_refid = 15;


-- sqlcl_snapshot {"hash":"94aeab931d426bb4832a870bb04e0f6a59f27332","type":"VIEW","name":"GOM_LIST_VALUE_NAMES","schemaName":"HALO","sxml":""}