alter table halodb.gom_rmd_x_territory
    add constraint gom_rmd_x_territory_fk
        foreign key ( rxt_rmdid,
                      rmd_revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
                on delete cascade
        disable;


-- sqlcl_snapshot {"hash":"a02c72508473d00fd573405c8539356377e0a134","type":"REF_CONSTRAINT","name":"GOM_RMD_X_TERRITORY_FK","schemaName":"HALODB","sxml":""}