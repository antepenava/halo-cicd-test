-- liquibase formatted sql
-- changeset HALO:1764329081543 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_lk_mpd_device_reg_status.sql
-- sqlcl_snapshot src/database/halo/views/vw_lk_mpd_device_reg_status.sql:null:e7c10e8a7e2d8cb2488c6e478852c77b6524212f:create

create or replace force editionable view halo.vw_lk_mpd_device_reg_status (
    lk_mpd_device_reg_status_id,
    device_reg_status_code,
    device_reg_status_name,
    lv_numval2
) as
    select
        lv_numval1  lk_mpd_device_reg_status_id,
        lv_charval2 device_reg_status_code,
        lv_charval1 device_reg_status_name,
        lv_numval2
    from
        halo.gom_lv lk
    where
        lk.lv_refid = 100589;

