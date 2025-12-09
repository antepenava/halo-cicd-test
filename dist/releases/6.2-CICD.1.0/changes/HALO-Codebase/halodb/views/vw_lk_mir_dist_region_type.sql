-- liquibase formatted sql
-- changeset HALODB:1764329918333 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_lk_mir_dist_region_type.sql
-- sqlcl_snapshot src/database/halodb/views/vw_lk_mir_dist_region_type.sql:null:99fcd748642bede92382a96ea02f5c3ea46940ae:create

create or replace force editionable view halodb.vw_lk_mir_dist_region_type (
    dist_region_type_id,
    dist_region_name,
    last_modified
) as
    select
        lk.lv_numval1                            as dist_region_type_id,
        lk.lv_charval1                           as dist_region_name,
        nvl(lk.lv_lastchanged, lk.lv_createtime) as last_modified
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 177
        and lk.entity_id = 1;

