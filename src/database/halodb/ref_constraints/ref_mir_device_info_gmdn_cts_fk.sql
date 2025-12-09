alter table halodb.mir_device_info_gmdn_cts
    add constraint ref_mir_device_info_gmdn_cts_fk
        foreign key ( mir_device_info_id )
            references halodb.mir_device_info ( mir_device_info_id )
        enable;


-- sqlcl_snapshot {"hash":"0a6743456519d7e70cc42ed15300bb722e1da816","type":"REF_CONSTRAINT","name":"REF_MIR_DEVICE_INFO_GMDN_CTS_FK","schemaName":"HALODB","sxml":""}