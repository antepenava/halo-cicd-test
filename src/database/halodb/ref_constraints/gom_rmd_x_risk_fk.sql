alter table halodb.gom_rmd_x_risk
    add constraint gom_rmd_x_risk_fk
        foreign key ( rxr_rmdid,
                      rmd_revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
                on delete cascade
        disable;


-- sqlcl_snapshot {"hash":"2b35c07fd2ba078e81bc9c755569c6baf09b4ce9","type":"REF_CONSTRAINT","name":"GOM_RMD_X_RISK_FK","schemaName":"HALODB","sxml":""}