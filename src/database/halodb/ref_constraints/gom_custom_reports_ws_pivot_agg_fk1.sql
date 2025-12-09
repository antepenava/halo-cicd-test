alter table halodb.gom_custom_reports_worksheet_pivot_agg
    add constraint gom_custom_reports_ws_pivot_agg_fk1
        foreign key ( pivot_id,
                      analysis_id,
                      entity_id )
            references halodb.gom_custom_reports_worksheet_pivot ( id,
                                                                   analysis_id,
                                                                   entity_id )
                on delete cascade
        enable;


-- sqlcl_snapshot {"hash":"5139c4790f509fdc7034f1cdaf10cdea274be877","type":"REF_CONSTRAINT","name":"GOM_CUSTOM_REPORTS_WS_PIVOT_AGG_FK1","schemaName":"HALODB","sxml":""}