alter table halodb.gom_e2br3_g_k_2_3_r
    add constraint cns_gom_e2br3_g_k_2_3_r_drug_id_fk
        foreign key ( product_id )
            references halodb.gom_e2br3_g_k ( id )
                on delete cascade
        enable;


-- sqlcl_snapshot {"hash":"e1338d1352343f136ebbd9ddf3e59cd8a7c24457","type":"REF_CONSTRAINT","name":"CNS_GOM_E2BR3_G_K_2_3_R_DRUG_ID_FK","schemaName":"HALODB","sxml":""}