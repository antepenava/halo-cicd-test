alter table halodb.gom_rms_x_product
    add constraint gom_rms_x_product_fk
        foreign key ( rxp_rmsid,
                      rms_revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
                on delete cascade
        disable;


-- sqlcl_snapshot {"hash":"4d0759e473968194619c707556fae5a98602ded6","type":"REF_CONSTRAINT","name":"GOM_RMS_X_PRODUCT_FK","schemaName":"HALODB","sxml":""}