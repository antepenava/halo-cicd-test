alter table halodb.gom_process_master_linked_records
    add constraint gom_process_master_linked_records_fk
        foreign key ( master_id,
                      revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
        disable;


-- sqlcl_snapshot {"hash":"841204a5f4aba3d6f16723330e5b76315cb0a6ff","type":"REF_CONSTRAINT","name":"GOM_PROCESS_MASTER_LINKED_RECORDS_FK","schemaName":"HALODB","sxml":""}