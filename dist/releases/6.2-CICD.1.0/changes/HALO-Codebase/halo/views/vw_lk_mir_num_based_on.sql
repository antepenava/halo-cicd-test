-- liquibase formatted sql
-- changeset HALO:1764329080487 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_lk_mir_num_based_on.sql
-- sqlcl_snapshot src/database/halo/views/vw_lk_mir_num_based_on.sql:null:68a40fba0f24d31b8fbdc667a04e2c252e485d27:create

create or replace force editionable view halo.vw_lk_mir_num_based_on (
    num_based_on_id,
    num_based_on_desc,
    last_modified
) as
    select
        lv_numval1                         num_based_on_id,
        lv_charval1                        num_based_on_desc,
        nvl(lv_lastchanged, lv_createtime) last_modified
    from
        halo.gom_lv lk
    where
        lk.lv_refid = 184;

