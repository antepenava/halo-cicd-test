alter table halodb.gom_orgentities
    add constraint gom_orgentities_fk
        foreign key ( orgentities_id,
                      revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
                on delete cascade
            enable novalidate;


-- sqlcl_snapshot {"hash":"3dcb5d0fa102308ecb652bfa39277b75cecf6f10","type":"REF_CONSTRAINT","name":"GOM_ORGENTITIES_FK","schemaName":"HALODB","sxml":""}