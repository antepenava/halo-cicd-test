create or replace force editionable view halodb.vw_lk_mir_sim_inc_time_period (
    sim_inc_time_period_id,
    sim_inc_time_period_name,
    last_modified
) as
    select
        lk.lv_numval1                            as sim_inc_time_period_id,
        lk.lv_charval1                           as sim_inc_time_period_name,
        nvl(lk.lv_lastchanged, lk.lv_createtime) as last_modified
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 176
        and lk.entity_id = 1;


-- sqlcl_snapshot {"hash":"f84b0f10f998143f5f723b274e04ac4aa4bd5195","type":"VIEW","name":"VW_LK_MIR_SIM_INC_TIME_PERIOD","schemaName":"HALODB","sxml":""}