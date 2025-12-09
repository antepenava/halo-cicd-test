alter table halodb.gom_rms_x_risk
    add constraint gom_rms_x_risk_fk2
        foreign key ( rxr_riskid,
                      risk_revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
                on delete cascade
        disable;


-- sqlcl_snapshot {"hash":"e4136abe64901fe6a3440227a821a9753a98ee4d","type":"REF_CONSTRAINT","name":"GOM_RMS_X_RISK_FK2","schemaName":"HALODB","sxml":""}