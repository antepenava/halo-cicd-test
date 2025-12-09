create or replace force editionable view halo.vw_lk_mir_device_class_ivdd (
    lk_mir_device_class_ivdd_id,
    device_class_ivdd_name,
    last_modified
) as
    select
        lv_numval1                         lk_mir_device_class_ivdd_id,
        lv_charval1                        device_class_ivdd_name,
        nvl(lv_lastchanged, lv_createtime) last_modified
    from
        halo.gom_lv lk
    where
        lv_refid = 166;


-- sqlcl_snapshot {"hash":"d2f90e75e53b121ae42fe363ae32fffac1879149","type":"VIEW","name":"VW_LK_MIR_DEVICE_CLASS_IVDD","schemaName":"HALO","sxml":""}