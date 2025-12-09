create or replace force editionable view halo.vw_lk_mir_device_location (
    lk_mir_device_location_id,
    device_location_name,
    last_modified
) as
    select
        lv_numval1                         lk_mir_device_location_id,
        lv_charval1                        device_location_name,
        nvl(lv_lastchanged, lv_createtime) last_modified
    from
        halo.gom_lv lk
    where
        lv_refid = 169;


-- sqlcl_snapshot {"hash":"62e8de23690b337029c0589d9011f66fdc3612a7","type":"VIEW","name":"VW_LK_MIR_DEVICE_LOCATION","schemaName":"HALO","sxml":""}