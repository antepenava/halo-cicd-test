-- liquibase formatted sql
-- changeset HALODB:1764329919117 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_lk_mir_reporter_type.sql
-- sqlcl_snapshot src/database/halodb/views/vw_lk_mir_reporter_type.sql:null:0b037eadc333ce298cbac9de791577e4c1ef2cd9:create

create or replace force editionable view halodb.vw_lk_mir_reporter_type (
    lk_mir_reporter_type_id,
    reporter_type_name,
    last_modified
) as
    select
        lk.lv_numval1                            as lk_mir_reporter_type_id,
        lk.lv_charval1                           as reporter_type_name,
        nvl(lk.lv_lastchanged, lk.lv_createtime) as last_modified
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 173
        and lk.entity_id = 1;

