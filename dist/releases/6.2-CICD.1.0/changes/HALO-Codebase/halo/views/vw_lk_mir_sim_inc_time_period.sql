-- liquibase formatted sql
-- changeset HALO:1764329080755 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_lk_mir_sim_inc_time_period.sql
-- sqlcl_snapshot src/database/halo/views/vw_lk_mir_sim_inc_time_period.sql:null:6462cf673e1745ccaa0f1b8135aecdb9b73bd5a9:create

create or replace force editionable view halo.vw_lk_mir_sim_inc_time_period (
    sim_inc_time_period_id,
    sim_inc_time_period_name,
    last_modified
) as
    select
        lv_numval1                         sim_inc_time_period_id,
        lv_charval1                        sim_inc_time_period_name,
        nvl(lv_lastchanged, lv_createtime) last_modified
    from
        halo.gom_lv lk
    where
        lv_refid = 176;

