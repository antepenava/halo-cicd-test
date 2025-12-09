create or replace force editionable view interface_datamart.vw_lk_mir_classification (
    classification_id,
    classification_name,
    last_modified_date
) as
    select
        lv_numval1                         classification_id,
        lv_charval1                        classification_name,
        nvl(lv_lastchanged, lv_createtime) last_modified_date
    from
        halodb.vw_gom_lv lk
    where
        lv_refid = 161;


-- sqlcl_snapshot {"hash":"c38c5b3ed777d134cb4531acff1ca0037b8e7738","type":"VIEW","name":"VW_LK_MIR_CLASSIFICATION","schemaName":"INTERFACE_DATAMART","sxml":""}