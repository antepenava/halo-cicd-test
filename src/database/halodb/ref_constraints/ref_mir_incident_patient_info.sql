alter table halodb.mir_incident
    add constraint ref_mir_incident_patient_info
        foreign key ( mir_patient_info_id )
            references halodb.mir_patient_info ( mir_patient_info_id )
        enable;


-- sqlcl_snapshot {"hash":"1bd982ae76cbe262066d3b189ee2444b425b04de","type":"REF_CONSTRAINT","name":"REF_MIR_INCIDENT_PATIENT_INFO","schemaName":"HALODB","sxml":""}