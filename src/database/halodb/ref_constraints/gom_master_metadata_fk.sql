alter table halodb.gom_master_metadata
    add constraint gom_master_metadata_fk
        foreign key ( master_id,
                      master_revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
                on delete cascade
        disable;


-- sqlcl_snapshot {"hash":"143c14f85478ff786a7a89c388eb9e3c25e3f388","type":"REF_CONSTRAINT","name":"GOM_MASTER_METADATA_FK","schemaName":"HALODB","sxml":""}