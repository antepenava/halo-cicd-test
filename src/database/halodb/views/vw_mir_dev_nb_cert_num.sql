create or replace force editionable view halodb.vw_mir_dev_nb_cert_num (
    mir_dev_nb_cert_num_id,
    mir_device_info_id,
    nb_cert_num_value,
    last_modified_date
) as
    select
        src.mir_dev_nb_cert_num_id,
        src.mir_device_info_id,
        src.nb_cert_num_value,
        src.last_modified_date
    from
        halodb.mir_dev_nb_cert_num src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"ba40a8c35b4b991ded3b9e701a534bcf76d5d766","type":"VIEW","name":"VW_MIR_DEV_NB_CERT_NUM","schemaName":"HALODB","sxml":""}