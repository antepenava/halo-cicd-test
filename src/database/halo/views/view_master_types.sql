create or replace force editionable view halo.view_master_types (
    type,
    type_id,
    wf_id
) as
    select
        lv_charval1 type,
        lv_numval1  type_id,
        lv_numval2  wf_id
    from
        gom_lv
    where
        lv_refid = 10;


-- sqlcl_snapshot {"hash":"6c479be955ec5a23fae6e8340faa7e6d2d0d8427","type":"VIEW","name":"VIEW_MASTER_TYPES","schemaName":"HALO","sxml":""}