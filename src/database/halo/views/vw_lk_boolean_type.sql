create or replace force editionable view halo.vw_lk_boolean_type (
    lk_boolean_type_id,
    lk_boolean_code,
    lk_boolean_name
) as
    select
        lv_numval1  lk_boolean_type_id,
        lv_charval2 lk_boolean_code,
        lv_charval1 lk_boolean_name
    from
        halo.gom_lv lk
    where
        lk.lv_refid = 100587;


-- sqlcl_snapshot {"hash":"e2fe3aca051f7a62c0280af3f874cbfca3d5510d","type":"VIEW","name":"VW_LK_BOOLEAN_TYPE","schemaName":"HALO","sxml":""}