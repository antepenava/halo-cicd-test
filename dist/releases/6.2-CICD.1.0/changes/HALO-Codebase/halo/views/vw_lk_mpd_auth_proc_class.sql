-- liquibase formatted sql
-- changeset HALO:1764329081111 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_lk_mpd_auth_proc_class.sql
-- sqlcl_snapshot src/database/halo/views/vw_lk_mpd_auth_proc_class.sql:null:1a58b8404e4e65cc7407f5b9fe8b899df1778bcb:create

create or replace force editionable view halo.vw_lk_mpd_auth_proc_class (
    lk_mpd_auth_proc_class_id,
    lk_mpd_auth_proc_class_code,
    lk_mpd_auth_proc_class_name,
    lk_mpd_auth_proc_class_cap_flag
) as
    select
        lv_numval1  lk_mpd_auth_proc_class_id,
        lv_charval2 lk_mpd_auth_proc_class_code,
        lv_charval1 lk_mpd_auth_proc_class_name,
        lv_numval2  lk_mpd_auth_proc_class_cap_flag
    from
        halo.gom_lv lk
    where
        lk.lv_refid = 100579;

