create or replace force editionable view halo.vw_lk_mir_dist_region_type (
    dist_region_type_id,
    dist_region_name,
    last_modified
) as
    select
        lv_numval1                         dist_region_type_id,
        lv_charval1                        dist_region_name,
        nvl(lv_lastchanged, lv_createtime) last_modified
    from
        halo.gom_lv lk
    where
        lv_refid = 177;


-- sqlcl_snapshot {"hash":"990078dd15db3dc483c8656d861a2c7cc7f4b66f","type":"VIEW","name":"VW_LK_MIR_DIST_REGION_TYPE","schemaName":"HALO","sxml":""}