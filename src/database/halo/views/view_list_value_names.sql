create or replace force editionable view halo.view_list_value_names (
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


-- sqlcl_snapshot {"hash":"4309e1f9c00efa1bbb6a9c8a62e9969d7715f7c5","type":"VIEW","name":"VIEW_LIST_VALUE_NAMES","schemaName":"HALO","sxml":""}