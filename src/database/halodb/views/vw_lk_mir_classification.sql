create or replace force editionable view halodb.vw_lk_mir_classification (
    lk_mir_classification_id,
    classification_name,
    last_modified
) as
    select
        lv_numval1                         lk_mir_classification_id,
        lv_charval1                        classification_name,
        nvl(lv_lastchanged, lv_createtime) last_modified
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 161
        and lk.entity_id = 1;


-- sqlcl_snapshot {"hash":"df13bd43b76f8a25279127643510b55d8ee6ecfc","type":"VIEW","name":"VW_LK_MIR_CLASSIFICATION","schemaName":"HALODB","sxml":""}