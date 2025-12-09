alter table halodb.gom_process_master_x_product
    add constraint gom_process_master_x_product_fk
        foreign key ( gxp_master_id,
                      gxp_revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
                on delete cascade
        disable;


-- sqlcl_snapshot {"hash":"0581444471d9e6c1379c3e928f7c9b049c74fd7e","type":"REF_CONSTRAINT","name":"GOM_PROCESS_MASTER_X_PRODUCT_FK","schemaName":"HALODB","sxml":""}