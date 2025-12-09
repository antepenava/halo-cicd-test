alter table halodb.gom_e2br3_g_k_9_i
    add constraint ref_adr_drug_event_adr_drug
        foreign key ( product_id )
            references halodb.gom_e2br3_g_k ( id )
                on delete cascade
        enable;


-- sqlcl_snapshot {"hash":"575b6647cd90f5a03fca202861e7351c2d9d7e71","type":"REF_CONSTRAINT","name":"REF_ADR_DRUG_EVENT_ADR_DRUG","schemaName":"HALODB","sxml":""}