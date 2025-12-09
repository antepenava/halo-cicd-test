alter table halodb.gom_custom_reports_worksheet_pivot_sort
    add constraint gom_custom_reports_ws_pivot_sort_fk1
        foreign key ( pivot_id,
                      analysis_id,
                      entity_id )
            references halodb.gom_custom_reports_worksheet_pivot ( id,
                                                                   analysis_id,
                                                                   entity_id )
                on delete cascade
        enable;


-- sqlcl_snapshot {"hash":"1586df8a50c46a9ff354e9ac779eb101bc0a255d","type":"REF_CONSTRAINT","name":"GOM_CUSTOM_REPORTS_WS_PIVOT_SORT_FK1","schemaName":"HALODB","sxml":""}