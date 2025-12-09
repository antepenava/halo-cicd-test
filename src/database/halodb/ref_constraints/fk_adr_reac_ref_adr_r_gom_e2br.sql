alter table halodb.adr_reaction_field
    add constraint fk_adr_reac_ref_adr_r_gom_e2br
        foreign key ( adr_reaction_id )
            references halodb.gom_e2br3_e ( id )
                on delete cascade
        enable;


-- sqlcl_snapshot {"hash":"43dfe5bdf8a6b003bddc0a5f46b3eb1046054078","type":"REF_CONSTRAINT","name":"FK_ADR_REAC_REF_ADR_R_GOM_E2BR","schemaName":"HALODB","sxml":""}