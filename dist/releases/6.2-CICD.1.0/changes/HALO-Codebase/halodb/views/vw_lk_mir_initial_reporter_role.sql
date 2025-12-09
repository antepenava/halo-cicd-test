-- liquibase formatted sql
-- changeset HALODB:1764329918485 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_lk_mir_initial_reporter_role.sql
-- sqlcl_snapshot src/database/halodb/views/vw_lk_mir_initial_reporter_role.sql:null:daaafe819a13b60c481b230143143dc979b4752d:create

create or replace force editionable view halodb.vw_lk_mir_initial_reporter_role (
    initial_reporter_role_id,
    initial_reporter_role_name,
    last_modified
) as
    select
        lv_numval1                         as initial_reporter_role_id,
        lv_charval1                        as initial_reporter_role_name,
        nvl(lv_lastchanged, lv_createtime) as last_modified
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 186
        and lk.entity_id = 1;

