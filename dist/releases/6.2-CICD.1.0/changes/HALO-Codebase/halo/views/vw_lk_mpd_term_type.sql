-- liquibase formatted sql
-- changeset HALO:1764329082192 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_lk_mpd_term_type.sql
-- sqlcl_snapshot src/database/halo/views/vw_lk_mpd_term_type.sql:null:2f5f7af9cc66b942ac22d918e487f958d620e94a:create

create or replace force editionable view halo.vw_lk_mpd_term_type (
    lk_mpd_term_type_id,
    lk_mpd_term_type_coding_scope,
    lk_mpd_term_type_code,
    lk_mpd_term_type_name
) as
    select
        lv_numval1  lk_mpd_term_type_id,
        lv_numval2  lk_mpd_term_type_coding_scope,
        lv_charval2 lk_mpd_term_type_code,
        lv_charval1 lk_mpd_term_type_name
    from
        halo.gom_lv lk
    where
        lk.lv_refid = 100581;

