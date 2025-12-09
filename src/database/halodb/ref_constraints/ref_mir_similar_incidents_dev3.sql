alter table halodb.mir_similar_incidents
    add constraint ref_mir_similar_incidents_dev3
        foreign key ( mir_time_period_n2_sid_id )
            references halodb.mir_similar_incidents_period ( mir_similar_incidents_period_id )
        enable;


-- sqlcl_snapshot {"hash":"07ab6a3530059c3cf4a6e8f65c5f066e4865bae2","type":"REF_CONSTRAINT","name":"REF_MIR_SIMILAR_INCIDENTS_DEV3","schemaName":"HALODB","sxml":""}