alter table halodb.mir_device_info
    add constraint ref_mir_device_info_mir_device_class_mdr_type
        foreign key ( mir_device_class_mdr_id )
            references halodb.mir_device_class_mdr ( mir_device_class_mdr_id )
        enable;


-- sqlcl_snapshot {"hash":"2ac17f725dd4f41da9fae6b2f8bcfb5b9ab67b3a","type":"REF_CONSTRAINT","name":"REF_MIR_DEVICE_INFO_MIR_DEVICE_CLASS_MDR_TYPE","schemaName":"HALODB","sxml":""}