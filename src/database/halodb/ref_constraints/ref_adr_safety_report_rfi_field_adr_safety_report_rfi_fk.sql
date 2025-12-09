alter table halodb.adr_safety_report_rfi_field
    add constraint ref_adr_safety_report_rfi_field_adr_safety_report_rfi_fk
        foreign key ( adr_safety_report_rfi_id )
            references halodb.adr_safety_report_rfi ( adr_safety_report_rfi_id )
        enable;


-- sqlcl_snapshot {"hash":"27591532e2d15fa6a316196fd47ee55988980392","type":"REF_CONSTRAINT","name":"REF_ADR_SAFETY_REPORT_RFI_FIELD_ADR_SAFETY_REPORT_RFI_FK","schemaName":"HALODB","sxml":""}