alter table halodb.gom_agreements
    add constraint gom_agreement_fk
        foreign key ( master_id,
                      revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
                on delete cascade
        disable;


-- sqlcl_snapshot {"hash":"b94d4d713952d5f360afde5bf99e577593fed0a0","type":"REF_CONSTRAINT","name":"GOM_AGREEMENT_FK","schemaName":"HALODB","sxml":""}