alter table halodb.mir_dev_ukab_cert_num
    add constraint ref_mir_ukab_cert_num_2_li_device_info
        foreign key ( mir_device_info_id )
            references halodb.mir_device_info ( mir_device_info_id )
        enable;


-- sqlcl_snapshot {"hash":"8c82d7759f55abe2d6a1581a14b765cd51ce40b9","type":"REF_CONSTRAINT","name":"REF_MIR_UKAB_CERT_NUM_2_LI_DEVICE_INFO","schemaName":"HALODB","sxml":""}