alter table halodb.mir_sae
    add constraint ref_mir_sae_sae_batch_fk
        foreign key ( sae_batch_id )
            references halodb.sae_batch ( sae_batch_id )
        enable;


-- sqlcl_snapshot {"hash":"a47db3171637728434a7d4b6ef7923d86f92ce2e","type":"REF_CONSTRAINT","name":"REF_MIR_SAE_SAE_BATCH_FK","schemaName":"HALODB","sxml":""}