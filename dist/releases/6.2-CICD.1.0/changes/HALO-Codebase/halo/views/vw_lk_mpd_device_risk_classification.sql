-- liquibase formatted sql
-- changeset HALO:1764329081611 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_lk_mpd_device_risk_classification.sql
-- sqlcl_snapshot src/database/halo/views/vw_lk_mpd_device_risk_classification.sql:null:6795fde07bb299b7ab1392fca49523bcdc5cf977:create

create or replace force editionable view halo.vw_lk_mpd_device_risk_classification (
    lk_mpd_device_risk_classification_id,
    device_risk_classification_code,
    device_risk_classification_name,
    last_modified_date
) as
    select
        lk.lv_numval1  lk_mpd_device_risk_classification_id,
        lk.lv_charval2 device_risk_classification_code,
        lk.lv_charval1 device_risk_classification_name,
   --LK.LV_NUMVAL2,
        lk.last_modified_date
    from
        halo.gom_lv lk
    where
        lk.lv_refid = 100590;

