alter table halodb.gom_process_child
    add constraint gom_process_child_fk
        foreign key ( child_id,
                      child_revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
                on delete cascade
        disable;


-- sqlcl_snapshot {"hash":"0e1ea0a13a6fa813660f1140b20ec80963145789","type":"REF_CONSTRAINT","name":"GOM_PROCESS_CHILD_FK","schemaName":"HALODB","sxml":""}