alter table halodb.gom_dev_mfr_inv
    add constraint cns_gom_dev_mfr_inv_fk
        foreign key ( gom_e2br3_g_k_device_id )
            references halodb.gom_e2br3_g_k_device ( gom_e2br3_g_k_device_id )
                on delete cascade
        enable;


-- sqlcl_snapshot {"hash":"c45258ca54c39b31c9bbeea7cd8d68ac4272b3fc","type":"REF_CONSTRAINT","name":"CNS_GOM_DEV_MFR_INV_FK","schemaName":"HALODB","sxml":""}