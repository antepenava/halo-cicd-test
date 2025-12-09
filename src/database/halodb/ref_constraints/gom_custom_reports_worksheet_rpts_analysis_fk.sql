alter table halodb.gom_custom_reports_worksheet_rpts
    add constraint gom_custom_reports_worksheet_rpts_analysis_fk
        foreign key ( analysis_id,
                      entity_id )
            references halodb.gom_custom_report_analysis ( id,
                                                           entity_id )
                on delete cascade
        enable;


-- sqlcl_snapshot {"hash":"913e304c9d33b9671aaf9d24370671bdaf28e9ab","type":"REF_CONSTRAINT","name":"GOM_CUSTOM_REPORTS_WORKSHEET_RPTS_ANALYSIS_FK","schemaName":"HALODB","sxml":""}