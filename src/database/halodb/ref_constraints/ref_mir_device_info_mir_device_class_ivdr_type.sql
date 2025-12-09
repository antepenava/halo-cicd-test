alter table halodb.mir_device_info
    add constraint ref_mir_device_info_mir_device_class_ivdr_type
        foreign key ( mir_device_class_ivdr_id )
            references halodb.mir_device_class_ivdr ( mir_device_class_ivdr_id )
        enable;


-- sqlcl_snapshot {"hash":"81125e7769d32e34224def85f6f5b9e31197488b","type":"REF_CONSTRAINT","name":"REF_MIR_DEVICE_INFO_MIR_DEVICE_CLASS_IVDR_TYPE","schemaName":"HALODB","sxml":""}