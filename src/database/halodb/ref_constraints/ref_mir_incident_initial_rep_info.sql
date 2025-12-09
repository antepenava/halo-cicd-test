alter table halodb.mir_incident
    add constraint ref_mir_incident_initial_rep_info
        foreign key ( mir_initial_reporter_info_id )
            references halodb.mir_initial_reporter_info ( mir_initial_reporter_info_id )
        enable;


-- sqlcl_snapshot {"hash":"3d258aa27c6385b317205d086624c61d299cacbc","type":"REF_CONSTRAINT","name":"REF_MIR_INCIDENT_INITIAL_REP_INFO","schemaName":"HALODB","sxml":""}