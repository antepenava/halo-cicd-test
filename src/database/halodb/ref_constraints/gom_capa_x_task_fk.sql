alter table halodb.gom_capa_x_task
    add constraint gom_capa_x_task_fk
        foreign key ( cxt_capaid,
                      capa_revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
        disable;


-- sqlcl_snapshot {"hash":"f9cccbd54d979f7d614d66418c56f8c8c13db415","type":"REF_CONSTRAINT","name":"GOM_CAPA_X_TASK_FK","schemaName":"HALODB","sxml":""}