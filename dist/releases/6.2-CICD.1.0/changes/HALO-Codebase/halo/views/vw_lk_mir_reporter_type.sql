-- liquibase formatted sql
-- changeset HALO:1764329080695 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_lk_mir_reporter_type.sql
-- sqlcl_snapshot src/database/halo/views/vw_lk_mir_reporter_type.sql:null:108d89c70afa523164ca0cd08f68f895969cd3ac:create

create or replace force editionable view halo.vw_lk_mir_reporter_type (
    reporter_type_id,
    reporter_type_name,
    last_modified
) as
    select
        lv_numval1                         reporter_type_id,
        lv_charval1                        reporter_type_name,
        nvl(lv_lastchanged, lv_createtime) last_modified
    from
        halo.gom_lv lk
    where
        lv_refid = 173;

