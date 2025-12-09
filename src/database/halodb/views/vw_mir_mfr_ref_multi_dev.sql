create or replace force editionable view halodb.vw_mir_mfr_ref_multi_dev (
    mir_mfr_ref_multi_dev_id,
    mir_admin_info_id,
    mfr_ref_multi_dev_value,
    last_modified_date
) as
    select
        mir_mfr_ref_multi_dev_id,
        mir_admin_info_id,
        mfr_ref_multi_dev_value,
        last_modified_date
    from
        halodb.mir_mfr_ref_multi_dev
    where
        entity_id = 1
        or entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"b2abea356513a4934e92f0871e90a554185b0b86","type":"VIEW","name":"VW_MIR_MFR_REF_MULTI_DEV","schemaName":"HALODB","sxml":""}