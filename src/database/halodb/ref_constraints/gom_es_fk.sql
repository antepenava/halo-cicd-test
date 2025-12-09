alter table halodb.gom_es
    add constraint gom_es_fk
        foreign key ( es_master_id,
                      revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
                on delete cascade
        disable;


-- sqlcl_snapshot {"hash":"24f613205f5bb73b88705fd32115904de87ad4f2","type":"REF_CONSTRAINT","name":"GOM_ES_FK","schemaName":"HALODB","sxml":""}