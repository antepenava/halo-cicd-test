alter table halodb.gom_risk_x_rmm
    add constraint gom_risk_x_rmm_fk
        foreign key ( rxr_riskid,
                      risk_revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
                on delete cascade
        disable;


-- sqlcl_snapshot {"hash":"6be3d715a05f2dcf3a4c8bcd9ca3999eee1fc164","type":"REF_CONSTRAINT","name":"GOM_RISK_X_RMM_FK","schemaName":"HALODB","sxml":""}