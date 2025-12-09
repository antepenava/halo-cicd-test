create or replace force editionable view interface_datamart.vw_lk_mir_ce_mark (
    ce_mark_id,
    ce_mark_name,
    last_modified_date
) as
    select
        lv_numval1                         ce_mark_id,
        lv_charval1                        ce_mark_name,
        nvl(lv_lastchanged, lv_createtime) last_modified_date
    from
        halodb.vw_gom_lv lk
    where
        lk.lv_refid = 182;


-- sqlcl_snapshot {"hash":"2459ff9f48614d7640ded84af49739e38ff85745","type":"VIEW","name":"VW_LK_MIR_CE_MARK","schemaName":"INTERFACE_DATAMART","sxml":""}