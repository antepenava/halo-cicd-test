alter table halodb.gom_rms_x_risk
    add constraint gom_rms_x_risk_fk
        foreign key ( rxr_rmsid,
                      rms_revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
                on delete cascade
        disable;


-- sqlcl_snapshot {"hash":"196ec003c3f91445b0eb9ce39e188dcf341cfb35","type":"REF_CONSTRAINT","name":"GOM_RMS_X_RISK_FK","schemaName":"HALODB","sxml":""}