alter table halodb.gom_custom_reports_worksheet_conditions
    add constraint gom_custom_reports_worksheet_cond_fk
        foreign key ( report_id,
                      analysis_id,
                      entity_id )
            references halodb.gom_custom_reports_worksheet_rpts ( id,
                                                                  analysis_id,
                                                                  entity_id )
                on delete cascade
        enable;


-- sqlcl_snapshot {"hash":"35a733667f74ee61a327d7109d4962e413db72f8","type":"REF_CONSTRAINT","name":"GOM_CUSTOM_REPORTS_WORKSHEET_COND_FK","schemaName":"HALODB","sxml":""}