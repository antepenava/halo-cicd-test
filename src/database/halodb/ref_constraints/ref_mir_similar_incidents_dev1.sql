alter table halodb.mir_similar_incidents
    add constraint ref_mir_similar_incidents_dev1
        foreign key ( mir_time_period_sid_id )
            references halodb.mir_similar_incidents_period ( mir_similar_incidents_period_id )
        enable;


-- sqlcl_snapshot {"hash":"055c63d9ea0f959a54f5bb2313f244f77d73640d","type":"REF_CONSTRAINT","name":"REF_MIR_SIMILAR_INCIDENTS_DEV1","schemaName":"HALODB","sxml":""}