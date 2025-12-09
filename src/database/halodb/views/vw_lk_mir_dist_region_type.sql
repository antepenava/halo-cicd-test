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


-- sqlcl_snapshot {"hash":"99fcd748642bede92382a96ea02f5c3ea46940ae","type":"VIEW","name":"VW_LK_MIR_DIST_REGION_TYPE","schemaName":"HALODB","sxml":""}