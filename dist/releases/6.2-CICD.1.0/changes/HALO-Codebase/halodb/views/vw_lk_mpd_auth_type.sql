-- liquibase formatted sql
-- changeset HALODB:1764329919749 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_lk_mpd_auth_type.sql
-- sqlcl_snapshot src/database/halodb/views/vw_lk_mpd_auth_type.sql:null:974f5ed879fb359a496b620ab572bb1a1adfa616:create

create or replace force editionable view halodb.vw_lk_mpd_auth_type (
    lk_mpd_auth_type_id,
    lk_mpd_auth_type_coding_scope,
    lk_mpd_auth_type_code,
    lk_mpd_auth_type_name,
    last_modified_date
) as
    select
        lk.lv_numval1         as lk_mpd_auth_type_id,
        lk.lv_numval2         as lk_mpd_auth_type_coding_scope,
        lk.lv_charval2        as lk_mpd_auth_type_code,
        lk.lv_charval1        as lk_mpd_auth_type_name,
        lk.last_modified_date as last_modified_date
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 100582
        and lk.entity_id = 1;

