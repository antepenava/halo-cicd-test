alter table halodb.mir_similar_incidents
    add constraint ref_mir_similar_incidents_dev4
        foreign key ( mir_time_period_n3_sid_id )
            references halodb.mir_similar_incidents_period ( mir_similar_incidents_period_id )
        enable;


-- sqlcl_snapshot {"hash":"c33ca60424d098c87cdd5c0e3f01793c15011fcf","type":"REF_CONSTRAINT","name":"REF_MIR_SIMILAR_INCIDENTS_DEV4","schemaName":"HALODB","sxml":""}