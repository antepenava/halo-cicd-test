alter table halodb.gom_custom_reports_worksheet_computation
    add constraint gom_custom_reports_comp_cols_fk
        foreign key ( report_id,
                      analysis_id,
                      entity_id )
            references halodb.gom_custom_reports_worksheet_rpts ( id,
                                                                  analysis_id,
                                                                  entity_id )
                on delete cascade
        enable;


-- sqlcl_snapshot {"hash":"e157ec7b225a78d89323dc3fe1798e9eb7fe3969","type":"REF_CONSTRAINT","name":"GOM_CUSTOM_REPORTS_COMP_COLS_FK","schemaName":"HALODB","sxml":""}