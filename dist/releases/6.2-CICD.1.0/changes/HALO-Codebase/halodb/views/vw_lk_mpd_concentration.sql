-- liquibase formatted sql
-- changeset HALODB:1764329919823 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_lk_mpd_concentration.sql
-- sqlcl_snapshot src/database/halodb/views/vw_lk_mpd_concentration.sql:null:7dd34f4df4ab0a90ae27b693390afab2e7a3297b:create

create or replace force editionable view halodb.vw_lk_mpd_concentration (
    mpd_concentration_id,
    mpd_concentration_code,
    mpd_concentration_name,
    last_modified_date
) as
    select
        lk.lv_numval1         as mpd_concentration_id,
        lk.lv_charval2        as mpd_concentration_code,
        lk.lv_charval1        as mpd_concentration_name,
        lk.last_modified_date as last_modified_date
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 100578
        and lk.entity_id = 1;

