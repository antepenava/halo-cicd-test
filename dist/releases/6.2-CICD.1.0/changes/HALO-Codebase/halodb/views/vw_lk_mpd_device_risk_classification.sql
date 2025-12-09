-- liquibase formatted sql
-- changeset HALODB:1764329920168 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_lk_mpd_device_risk_classification.sql
-- sqlcl_snapshot src/database/halodb/views/vw_lk_mpd_device_risk_classification.sql:null:b3fa562308a5b2f4fe0fe25dcbbd8788360a6f1a:create

create or replace force editionable view halodb.vw_lk_mpd_device_risk_classification (
    pk,
    code,
    description,
    last_modified_date
) as
    select
        lk.lv_numval1  pk,
        lk.lv_charval2 code,
        lk.lv_charval1 description,
   --LK.LV_NUMVAL2,
        lk.last_modified_date
    from
        halodb.gom_lv lk
    where
        lk.lv_refid = 100590;

