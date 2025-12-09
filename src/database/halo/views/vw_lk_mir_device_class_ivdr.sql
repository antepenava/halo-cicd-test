create or replace force editionable view halo.vw_lk_mir_device_class_ivdr (
    lk_mir_device_class_ivdr_id,
    device_class_ivdr_name
) as
    select
        lv_numval1  lk_mir_device_class_ivdr_id,
        lv_charval1 device_class_ivdr_name
    from
        halo.gom_lv lk
    where
        lk.lv_refid = 168;


-- sqlcl_snapshot {"hash":"55e9b33dc97c4bda88d629570c5a2e41453d1005","type":"VIEW","name":"VW_LK_MIR_DEVICE_CLASS_IVDR","schemaName":"HALO","sxml":""}