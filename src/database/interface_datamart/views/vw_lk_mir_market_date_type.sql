create or replace force editionable view interface_datamart.vw_lk_mir_market_date_type (
    market_date_type_id,
    market_date_type_name,
    last_modified_date
) as
    select
        lv_numval1                         market_date_type_id,
        lv_charval1                        market_date_type_name,
        nvl(lv_lastchanged, lv_createtime) last_modified_date
    from
        halodb.vw_gom_lv lk
    where
        lk.lv_refid = 163;


-- sqlcl_snapshot {"hash":"722517b94cd08e0ed5617751711e4c7bfdaede4b","type":"VIEW","name":"VW_LK_MIR_MARKET_DATE_TYPE","schemaName":"INTERFACE_DATAMART","sxml":""}