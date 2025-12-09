-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329975196 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_lk_mir_sim_inc_time_period.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_lk_mir_sim_inc_time_period.sql:null:85ef47c2091c607ebf3b7df776ee332b21fa97ca:create

create or replace force editionable view interface_datamart.vw_lk_mir_sim_inc_time_period (
    sim_inc_time_period_id,
    sim_inc_time_period_name,
    last_modified_date
) as
    select
        lv_numval1                         sim_inc_time_period_id,
        lv_charval1                        sim_inc_time_period_name,
        nvl(lv_lastchanged, lv_createtime) last_modified_date
    from
        halodb.vw_gom_lv lk
    where
        lv_refid = 176;

