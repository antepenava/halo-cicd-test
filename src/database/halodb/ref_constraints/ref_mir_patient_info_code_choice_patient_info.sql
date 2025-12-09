alter table halodb.mir_patient_info_code_choice
    add constraint ref_mir_patient_info_code_choice_patient_info
        foreign key ( mir_patient_info_id )
            references halodb.mir_patient_info ( mir_patient_info_id )
        enable;


-- sqlcl_snapshot {"hash":"057769fe3e283fdbcac50152515428fcddeb57b8","type":"REF_CONSTRAINT","name":"REF_MIR_PATIENT_INFO_CODE_CHOICE_PATIENT_INFO","schemaName":"HALODB","sxml":""}