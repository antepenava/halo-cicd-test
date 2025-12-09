alter table halodb.mir_incident
    add constraint ref_mir_incident_mir_psr_fk
        foreign key ( mir_psr_id )
            references halodb.mir_psr ( mir_psr_id )
        enable;


-- sqlcl_snapshot {"hash":"4a21cac96f12474baac59fea63e38693736fe309","type":"REF_CONSTRAINT","name":"REF_MIR_INCIDENT_MIR_PSR_FK","schemaName":"HALODB","sxml":""}