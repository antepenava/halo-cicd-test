alter table halodb.gom_e2bfda_b_4_k_20
    add constraint cns_gom_e2bfda_b_4_k_20_fk
        foreign key ( product_id )
            references halodb.gom_e2br3_g_k ( id )
                on delete cascade
        enable;


-- sqlcl_snapshot {"hash":"677e61af883c4e199cfa844d84fabfbe7a25f5a9","type":"REF_CONSTRAINT","name":"CNS_GOM_E2BFDA_B_4_K_20_FK","schemaName":"HALODB","sxml":""}