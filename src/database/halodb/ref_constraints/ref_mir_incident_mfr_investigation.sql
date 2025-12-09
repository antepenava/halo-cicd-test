alter table halodb.mir_incident
    add constraint ref_mir_incident_mfr_investigation
        foreign key ( mir_mfr_investigation_id )
            references halodb.mir_mfr_investigation ( mir_mfr_investigation_id )
        enable;


-- sqlcl_snapshot {"hash":"f917eb43d3cc4b6190093f3d0039fbf626f0bea9","type":"REF_CONSTRAINT","name":"REF_MIR_INCIDENT_MFR_INVESTIGATION","schemaName":"HALODB","sxml":""}