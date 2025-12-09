alter table halodb.adr_safety_report_field
    add constraint ref_adr_safety_report_field_adr_safety_report_id
        foreign key ( adr_safety_report_id )
            references halodb.gom_e2br3_c ( id )
        enable;


-- sqlcl_snapshot {"hash":"36fb81bf7b637356a391fe2694ca1cef87ecc87e","type":"REF_CONSTRAINT","name":"REF_ADR_SAFETY_REPORT_FIELD_ADR_SAFETY_REPORT_ID","schemaName":"HALODB","sxml":""}