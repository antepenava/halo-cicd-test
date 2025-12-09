alter table halodb.gom_e2br3_g_k_9_i
    add constraint ref_adr_drug_reaction_adr_reaction
        foreign key ( event_id )
            references halodb.gom_e2br3_e ( id )
                on delete cascade
        enable;


-- sqlcl_snapshot {"hash":"283d70e2ceb015678431cb5420fb78700964db79","type":"REF_CONSTRAINT","name":"REF_ADR_DRUG_REACTION_ADR_REACTION","schemaName":"HALODB","sxml":""}