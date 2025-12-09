alter table halodb.mir_clinical_event_info_code_choice
    add constraint ref_mir_clinical_event_info_code_choice_mir_clinical_event_info
        foreign key ( mir_clinical_event_info_id )
            references halodb.mir_clinical_event_info ( mir_clinical_event_info_id )
        enable;


-- sqlcl_snapshot {"hash":"6b78b54a124bf40ab0238adaae341859b7f6f995","type":"REF_CONSTRAINT","name":"REF_MIR_CLINICAL_EVENT_INFO_CODE_CHOICE_MIR_CLINICAL_EVENT_INFO","schemaName":"HALODB","sxml":""}