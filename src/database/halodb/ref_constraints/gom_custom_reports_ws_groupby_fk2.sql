alter table halodb.gom_custom_reports_worksheet_group_by
    add constraint gom_custom_reports_ws_groupby_fk2
        foreign key ( report_id,
                      analysis_id,
                      entity_id )
            references halodb.gom_custom_reports_worksheet_rpts ( id,
                                                                  analysis_id,
                                                                  entity_id )
                on delete cascade
        enable;


-- sqlcl_snapshot {"hash":"49d5c7540976bf55301c75cc3ccadadbcb1879c5","type":"REF_CONSTRAINT","name":"GOM_CUSTOM_REPORTS_WS_GROUPBY_FK2","schemaName":"HALODB","sxml":""}