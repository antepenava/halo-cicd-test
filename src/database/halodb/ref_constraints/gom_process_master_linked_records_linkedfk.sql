alter table halodb.gom_process_master_linked_records
    add constraint gom_process_master_linked_records_linkedfk
        foreign key ( linked_master_id,
                      linked_revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
        disable;


-- sqlcl_snapshot {"hash":"0bef86586b274a221fd5eb53a6d86237a24684b1","type":"REF_CONSTRAINT","name":"GOM_PROCESS_MASTER_LINKED_RECORDS_LINKEDFK","schemaName":"HALODB","sxml":""}