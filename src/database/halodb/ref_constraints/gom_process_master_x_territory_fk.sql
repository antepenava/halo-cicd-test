alter table halodb.gom_process_master_x_territory
    add constraint gom_process_master_x_territory_fk
        foreign key ( gxt_master_id,
                      gxt_revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
                on delete cascade
        disable;


-- sqlcl_snapshot {"hash":"e14c2f80e335368d3cc169d1b5cfa961a1bf7447","type":"REF_CONSTRAINT","name":"GOM_PROCESS_MASTER_X_TERRITORY_FK","schemaName":"HALODB","sxml":""}