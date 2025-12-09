alter table halodb.gom_rmd_x_rmm
    add constraint gom_rmd_x_rmm_fk
        foreign key ( rxr_rmdid,
                      rmd_revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
                on delete cascade
        disable;


-- sqlcl_snapshot {"hash":"37b74e1789d9d49c6de5b51b13115a18d8ae6215","type":"REF_CONSTRAINT","name":"GOM_RMD_X_RMM_FK","schemaName":"HALODB","sxml":""}