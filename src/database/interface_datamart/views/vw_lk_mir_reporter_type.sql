create or replace force editionable view interface_datamart.vw_lk_mir_reporter_type (
    reporter_type_id,
    reporter_type_name,
    last_modified_date
) as
    select
        lv_numval1                         reporter_type_id,
        lv_charval1                        reporter_type_name,
        nvl(lv_lastchanged, lv_createtime) last_modified_date
    from
        halodb.vw_gom_lv lk
    where
        lv_refid = 173;


-- sqlcl_snapshot {"hash":"32d6a38d039074888e4bdbd571dc53d470bdda5b","type":"VIEW","name":"VW_LK_MIR_REPORTER_TYPE","schemaName":"INTERFACE_DATAMART","sxml":""}