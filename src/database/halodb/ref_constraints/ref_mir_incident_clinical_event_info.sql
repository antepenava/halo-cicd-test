alter table halodb.mir_incident
    add constraint ref_mir_incident_clinical_event_info
        foreign key ( mir_clinical_event_info_id )
            references halodb.mir_clinical_event_info ( mir_clinical_event_info_id )
        enable;


-- sqlcl_snapshot {"hash":"399fa73523ea6388229405a021b60a78e5490f79","type":"REF_CONSTRAINT","name":"REF_MIR_INCIDENT_CLINICAL_EVENT_INFO","schemaName":"HALODB","sxml":""}