create or replace force editionable view interface_datamart.vw_lk_mir_gender (
    gender_id,
    gender_description,
    last_modified_date
) as
    select
        lv_numval1                         gender_id,
        lv_charval1                        gender_description,
        nvl(lv_lastchanged, lv_createtime) last_modified_date
    from
        halodb.vw_gom_lv lk
    where
        lk.lv_refid = 185;


-- sqlcl_snapshot {"hash":"95cd2486aa1395c0cc65608b061b29f6f1285ad8","type":"VIEW","name":"VW_LK_MIR_GENDER","schemaName":"INTERFACE_DATAMART","sxml":""}