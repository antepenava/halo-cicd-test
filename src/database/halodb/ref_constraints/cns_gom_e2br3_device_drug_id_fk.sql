alter table halodb.gom_e2br3_g_k_device
    add constraint cns_gom_e2br3_device_drug_id_fk
        foreign key ( gom_e2br3_g_k_id )
            references halodb.gom_e2br3_g_k ( id )
                on delete cascade
        enable;


-- sqlcl_snapshot {"hash":"1f8384810bcd95bf3d44aeb648da0a86161fbbda","type":"REF_CONSTRAINT","name":"CNS_GOM_E2BR3_DEVICE_DRUG_ID_FK","schemaName":"HALODB","sxml":""}