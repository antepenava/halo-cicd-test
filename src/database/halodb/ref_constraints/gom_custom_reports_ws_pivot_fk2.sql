alter table halodb.gom_custom_reports_worksheet_pivot
    add constraint gom_custom_reports_ws_pivot_fk2
        foreign key ( report_id,
                      analysis_id,
                      entity_id )
            references halodb.gom_custom_reports_worksheet_rpts ( id,
                                                                  analysis_id,
                                                                  entity_id )
                on delete cascade
        enable;


-- sqlcl_snapshot {"hash":"4a907e9187b1a7ae09ddd1eacbbf89bc77f051f9","type":"REF_CONSTRAINT","name":"GOM_CUSTOM_REPORTS_WS_PIVOT_FK2","schemaName":"HALODB","sxml":""}