-- liquibase formatted sql
-- changeset HALO:1764329081231 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_lk_mpd_auth_type.sql
-- sqlcl_snapshot src/database/halo/views/vw_lk_mpd_auth_type.sql:null:bdd76f5ac98db43ed3c693c0776c26143e59de27:create

create or replace force editionable view halo.vw_lk_mpd_auth_type (
    lk_mpd_auth_type_id,
    lk_mpd_auth_type_coding_scope,
    lk_mpd_auth_type_code,
    lk_mpd_auth_type_name
) as
    select
        lv_numval1  lk_mpd_auth_type_id,
        lv_numval2  lk_mpd_auth_type_coding_scope,
        lv_charval2 lk_mpd_auth_type_code,
        lv_charval1 lk_mpd_auth_type_name
    from
        halo.gom_lv lk
    where
        lk.lv_refid = 100582;

