-- liquibase formatted sql
-- changeset HALO:1764329080077 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_lk_mir_initial_reporter_role.sql
-- sqlcl_snapshot src/database/halo/views/vw_lk_mir_initial_reporter_role.sql:null:2146f9a390ed7b2f645c946c1f29ed5b65858c66:create

create or replace force editionable view halo.vw_lk_mir_initial_reporter_role (
    initial_reporter_role_id,
    initial_reporter_role_name,
    last_modified
) as
    select
        lv_numval1                         initial_reporter_role_id,
        lv_charval1                        initial_reporter_role_name,
        nvl(lv_lastchanged, lv_createtime) last_modified
    from
        halo.gom_lv lk
    where
        lk.lv_refid = 186;

