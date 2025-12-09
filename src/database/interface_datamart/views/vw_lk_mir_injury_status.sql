create or replace force editionable view interface_datamart.vw_lk_mir_injury_status (
    injury_status_id,
    injury_status_name,
    last_modified_date
) as
    select
        lv_numval1                         injury_status_id,
        lv_charval1                        injury_status_name,
        nvl(lv_lastchanged, lv_createtime) last_modified_date
    from
        halodb.vw_gom_lv lk
    where
        lk.lv_refid = 181;


-- sqlcl_snapshot {"hash":"426c4e63e90638e7f3b6026114c7ca0cb70cd627","type":"VIEW","name":"VW_LK_MIR_INJURY_STATUS","schemaName":"INTERFACE_DATAMART","sxml":""}