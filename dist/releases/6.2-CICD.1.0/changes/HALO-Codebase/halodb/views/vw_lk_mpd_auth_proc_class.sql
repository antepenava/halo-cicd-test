-- liquibase formatted sql
-- changeset HALODB:1764329919606 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_lk_mpd_auth_proc_class.sql
-- sqlcl_snapshot src/database/halodb/views/vw_lk_mpd_auth_proc_class.sql:null:d52cae97d5a61bea3a787bbbaa491bc15cc5d4c1:create

create or replace force editionable view halodb.vw_lk_mpd_auth_proc_class (
    lk_mpd_auth_proc_class_id,
    lk_mpd_auth_proc_class_code,
    lk_mpd_auth_proc_class_name,
    lk_mpd_auth_proc_class_cap_flag,
    last_modified_date
) as
    select
        lk.lv_numval1         as lk_mpd_auth_proc_class_id,
        lk.lv_charval2        as lk_mpd_auth_proc_class_code,
        lk.lv_charval1        as lk_mpd_auth_proc_class_name,
        lk.lv_numval2         as lk_mpd_auth_proc_class_cap_flag,
        lk.last_modified_date as last_modified_date
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 100579
        and lk.entity_id = 1;

