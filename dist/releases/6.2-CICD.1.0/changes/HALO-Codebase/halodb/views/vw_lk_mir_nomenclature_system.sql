-- liquibase formatted sql
-- changeset HALODB:1764329918838 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_lk_mir_nomenclature_system.sql
-- sqlcl_snapshot src/database/halodb/views/vw_lk_mir_nomenclature_system.sql:null:da8d5759553050844876722f5c831ba15823318d:create

create or replace force editionable view halodb.vw_lk_mir_nomenclature_system (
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
        halodb.gom_lv lk
    where
            lk.lv_refid = 162
        and lk.entity_id = 1;

