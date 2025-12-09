-- liquibase formatted sql
-- changeset HALO:1764329080421 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_lk_mir_nomenclature_system.sql
-- sqlcl_snapshot src/database/halo/views/vw_lk_mir_nomenclature_system.sql:null:5e209cf77f112d0656e749616ecd594b1d79833a:create

create or replace force editionable view halo.vw_lk_mir_nomenclature_system (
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

