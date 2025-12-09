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


-- sqlcl_snapshot {"hash":"77164cd29eaabe2b66eb5df534256587be98fcdf","type":"VIEW","name":"VW_LK_MIR_DIST_REGION_TYPE","schemaName":"INTERFACE_DATAMART","sxml":""}