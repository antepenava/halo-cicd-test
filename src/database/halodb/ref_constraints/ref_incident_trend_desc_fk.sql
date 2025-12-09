alter table halodb.mir_incident
    add constraint ref_incident_trend_desc_fk
        foreign key ( mir_trend_id )
            references halodb.mir_trend ( mir_trend_id )
        enable;


-- sqlcl_snapshot {"hash":"e7dcd7e1bd43f9b4fd0d91ae4ad7febcf94491cd","type":"REF_CONSTRAINT","name":"REF_INCIDENT_TREND_DESC_FK","schemaName":"HALODB","sxml":""}