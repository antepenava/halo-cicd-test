create or replace force editionable view halo.vw_lk_mir_market_date_type (
    lk_mir_market_date_type_id,
    market_date_type_name,
    last_modified
) as
    select
        lv_numval1                         lk_mir_market_date_type_id,
        lv_charval1                        market_date_type_name,
        nvl(lv_lastchanged, lv_createtime) last_modified
    from
        halo.gom_lv lk
    where
        lk.lv_refid = 163;


-- sqlcl_snapshot {"hash":"284ddbe8ee3ccb60896228a1047545304de6ef73","type":"VIEW","name":"VW_LK_MIR_MARKET_DATE_TYPE","schemaName":"HALO","sxml":""}