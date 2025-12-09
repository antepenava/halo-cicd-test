alter table halodb.mir_similar_incidents
    add constraint ref_mir_similar_incidents_dev2
        foreign key ( mir_time_period_n1_sid_id )
            references halodb.mir_similar_incidents_period ( mir_similar_incidents_period_id )
        enable;


-- sqlcl_snapshot {"hash":"370b631d5a69a583dfefaea711fcb9bd19a844aa","type":"REF_CONSTRAINT","name":"REF_MIR_SIMILAR_INCIDENTS_DEV2","schemaName":"HALODB","sxml":""}