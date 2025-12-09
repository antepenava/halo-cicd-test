alter table halodb.gom_risk_x_rmm
    add constraint gom_risk_x_rmm_fk2
        foreign key ( rxr_rmmid,
                      rmm_revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
        disable;


-- sqlcl_snapshot {"hash":"14a99a67a9ddeabd2b3b883007d4821353759c0d","type":"REF_CONSTRAINT","name":"GOM_RISK_X_RMM_FK2","schemaName":"HALODB","sxml":""}