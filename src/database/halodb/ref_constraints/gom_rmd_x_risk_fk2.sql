alter table halodb.gom_rmd_x_risk
    add constraint gom_rmd_x_risk_fk2
        foreign key ( rxr_riskid,
                      risk_revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
                on delete cascade
        disable;


-- sqlcl_snapshot {"hash":"5e6797c342873aceea41dfc5be256123992e2adb","type":"REF_CONSTRAINT","name":"GOM_RMD_X_RISK_FK2","schemaName":"HALODB","sxml":""}