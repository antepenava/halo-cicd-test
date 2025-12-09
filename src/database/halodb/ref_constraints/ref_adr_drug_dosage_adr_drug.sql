alter table halodb.gom_e2br3_g_k_4_r
    add constraint ref_adr_drug_dosage_adr_drug
        foreign key ( product_id )
            references halodb.gom_e2br3_g_k ( id )
                on delete cascade
        enable;


-- sqlcl_snapshot {"hash":"4f118c3a95c17f77112b3611e993f8bccef4c25f","type":"REF_CONSTRAINT","name":"REF_ADR_DRUG_DOSAGE_ADR_DRUG","schemaName":"HALODB","sxml":""}