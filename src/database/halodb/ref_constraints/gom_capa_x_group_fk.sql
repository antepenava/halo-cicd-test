alter table halodb.gom_capa_x_group
    add constraint gom_capa_x_group_fk
        foreign key ( cxg_capaid,
                      capa_revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
                on delete cascade
        disable;


-- sqlcl_snapshot {"hash":"896d1fb71c27ae2d6812912f2e2735b76ca5a5cb","type":"REF_CONSTRAINT","name":"GOM_CAPA_X_GROUP_FK","schemaName":"HALODB","sxml":""}