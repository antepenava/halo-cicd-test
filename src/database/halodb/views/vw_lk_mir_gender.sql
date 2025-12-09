create or replace force editionable view halodb.vw_lk_mir_gender (
    gender_id,
    gender_name,
    last_modified
) as
    select
        lk.lv_numval1                            as gender_id,
        lk.lv_charval1                           as gender_name,
        nvl(lk.lv_lastchanged, lk.lv_createtime) as last_modified
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 185
        and lk.entity_id = 1;


-- sqlcl_snapshot {"hash":"1c2435e96d0c8b8bf29bdd21b00c707c3f8183bf","type":"VIEW","name":"VW_LK_MIR_GENDER","schemaName":"HALODB","sxml":""}