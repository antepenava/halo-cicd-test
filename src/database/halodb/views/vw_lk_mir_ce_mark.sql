create or replace force editionable view halodb.vw_lk_mir_ce_mark (
    ce_mark_id,
    ce_mark_name,
    last_modified
) as
    select
        lv_numval1                         ce_mark_id,
        lv_charval1                        ce_mark_name,
        nvl(lv_lastchanged, lv_createtime) last_modified
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 182
        and lk.entity_id = 1;


-- sqlcl_snapshot {"hash":"b22433950a5d91014d55c78329b1823c39637c11","type":"VIEW","name":"VW_LK_MIR_CE_MARK","schemaName":"HALODB","sxml":""}