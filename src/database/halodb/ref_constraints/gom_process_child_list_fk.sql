alter table halodb.gom_process_child_list
    add constraint gom_process_child_list_fk
        foreign key ( master_id,
                      master_revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
                on delete cascade
        disable;


-- sqlcl_snapshot {"hash":"d16d7e2e7339b4a9c8124f35ba9f15654371aead","type":"REF_CONSTRAINT","name":"GOM_PROCESS_CHILD_LIST_FK","schemaName":"HALODB","sxml":""}