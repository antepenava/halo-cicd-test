-- liquibase formatted sql
-- changeset HALO:1764329081055 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_lk_mpd_auth_proc.sql
-- sqlcl_snapshot src/database/halo/views/vw_lk_mpd_auth_proc.sql:null:904390e90cfa983872ebef6a4a1a392c1c6f7f6c:create

create or replace force editionable view halo.vw_lk_mpd_auth_proc (
    lk_mir_nom_code_sys_id,
    code,
    description,
    todo
) as
    select
        lv_numval1  lk_mir_nom_code_sys_id,
        lv_charval2 code,
        lv_charval1 description,
        lv_numval2  todo
    from
        halo.gom_lv lk
    where
        lk.lv_refid = 162;

