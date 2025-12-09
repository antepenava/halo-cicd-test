alter table halodb.gom_e2br3_g_k_7_r
    add constraint cns_gom_e2br3_g_k_7_r_drug_id_fk
        foreign key ( product_id )
            references halodb.gom_e2br3_g_k ( id )
                on delete cascade
        enable;


-- sqlcl_snapshot {"hash":"2c7d02a1bb633d4e0732a1d000b0a199e6b49feb","type":"REF_CONSTRAINT","name":"CNS_GOM_E2BR3_G_K_7_R_DRUG_ID_FK","schemaName":"HALODB","sxml":""}