alter table halodb.mir_dev_ukab_id_num
    add constraint ref_mir_ukab_cert_num_li_device_info
        foreign key ( mir_device_info_id )
            references halodb.mir_device_info ( mir_device_info_id )
        enable;


-- sqlcl_snapshot {"hash":"3e0678a17e29e1549a7793306c09bfbc47bafb07","type":"REF_CONSTRAINT","name":"REF_MIR_UKAB_CERT_NUM_LI_DEVICE_INFO","schemaName":"HALODB","sxml":""}