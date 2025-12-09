alter table halodb.gom_e2br3_g_k_10_r
    add constraint ref_adr_drug_additional_adr_drug
        foreign key ( product_id )
            references halodb.gom_e2br3_g_k ( id )
                on delete cascade
        enable;


-- sqlcl_snapshot {"hash":"9c534b33b83e17a079db769edaed7be549fc62e4","type":"REF_CONSTRAINT","name":"REF_ADR_DRUG_ADDITIONAL_ADR_DRUG","schemaName":"HALODB","sxml":""}