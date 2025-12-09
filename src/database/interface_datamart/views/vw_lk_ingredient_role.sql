create or replace force editionable view interface_datamart.vw_lk_ingredient_role (
    ingredient_role_id,
    ingredient_role_code,
    ingredient_role_name,
    last_modified_date
) as
    select
        lv_numval1     ingredient_role_id,
        lv_charval2    ingredient_role_code,
        lv_charval1    ingredient_role_name,
        lv_lastchanged last_modified_date
    from
        halodb.vw_gom_lv lk
    where
        lk.lv_refid = 100576;


-- sqlcl_snapshot {"hash":"5e9d77bd6b20330a2b149cc6ab0afa990afbb94d","type":"VIEW","name":"VW_LK_INGREDIENT_ROLE","schemaName":"INTERFACE_DATAMART","sxml":""}