-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329974439 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_lk_mir_dist_region_type.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_lk_mir_dist_region_type.sql:null:77164cd29eaabe2b66eb5df534256587be98fcdf:create

create or replace force editionable view interface_datamart.vw_lk_mir_dist_region_type (
    dist_region_type_id,
    dist_region_name,
    last_modified_date
) as
    select
        lv_numval1                         dist_region_type_id,
        lv_charval1                        dist_region_name,
        nvl(lv_lastchanged, lv_createtime) last_modified_date
    from
        halodb.vw_gom_lv lk
    where
        lv_refid = 177;

