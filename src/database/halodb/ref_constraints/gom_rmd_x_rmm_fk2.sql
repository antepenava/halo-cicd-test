alter table halodb.gom_rmd_x_rmm
    add constraint gom_rmd_x_rmm_fk2
        foreign key ( rxr_rmmid,
                      rmm_revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
                on delete cascade
        disable;


-- sqlcl_snapshot {"hash":"7d406ad843c4dd12dfca1f648b31c06112993a68","type":"REF_CONSTRAINT","name":"GOM_RMD_X_RMM_FK2","schemaName":"HALODB","sxml":""}