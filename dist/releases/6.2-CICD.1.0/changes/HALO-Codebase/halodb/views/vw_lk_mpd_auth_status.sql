-- liquibase formatted sql
-- changeset HALODB:1764329919682 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_lk_mpd_auth_status.sql
-- sqlcl_snapshot src/database/halodb/views/vw_lk_mpd_auth_status.sql:null:891ebcab05e808c47733f13ec0d1a00563fa0111:create

create or replace force editionable view halodb.vw_lk_mpd_auth_status (
    lk_mpd_auth_status_id,
    lk_mpd_auth_status_code,
    lk_mpd_auth_status_name,
    lk_mpd_auth_status_valid_ma,
    last_modified_date
) as
    select
        lk.lv_numval1         as k_mpd_auth_status_id,
        lk.lv_charval2        as lk_mpd_auth_status_code,
        lk.lv_charval1        as lk_mpd_auth_status_name,
        lk.lv_numval2         as lk_mpd_auth_status_valid_ma,
        lk.last_modified_date as last_modified_date
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 100580
        and lk.entity_id = 1;

