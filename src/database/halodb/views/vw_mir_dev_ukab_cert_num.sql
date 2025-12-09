create or replace force editionable view halodb.vw_mir_dev_ukab_cert_num (
    mir_dev_ukab_cert_num_id,
    mir_device_info_id,
    ukab_cert_num_value,
    last_modified_date
) as
    select
        src.mir_dev_ukab_cert_num_id,
        src.mir_device_info_id,
        src.ukab_cert_num_value,
        src.last_modified_date
    from
        halodb.mir_dev_ukab_cert_num src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"8a645aa31cdfbcc433e4a0a33c9ecb6bb5638b1c","type":"VIEW","name":"VW_MIR_DEV_UKAB_CERT_NUM","schemaName":"HALODB","sxml":""}