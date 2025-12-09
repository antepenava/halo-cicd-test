create or replace force editionable view halo.vw_lk_mir_classification (
    lk_mir_classification_id,
    classification_name,
    last_modified
) as
    select
        lv_numval1                         lk_mir_classification_id,
        lv_charval1                        classification_name,
        nvl(lv_lastchanged, lv_createtime) last_modified
    from
        halo.gom_lv lk
    where
        lv_refid = 161;


-- sqlcl_snapshot {"hash":"59bf2870707dc0539ce8f83d0bf7c9a444326ada","type":"VIEW","name":"VW_LK_MIR_CLASSIFICATION","schemaName":"HALO","sxml":""}