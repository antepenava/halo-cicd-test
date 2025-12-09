alter table halodb.mir_contact_info_reporter
    add constraint ref_mir_contact_info_rep_ar_details
        foreign key ( mir_contact_info_auth_rep_details_id )
            references halodb.mir_reporter_details ( mir_reporter_details_id )
        enable;


-- sqlcl_snapshot {"hash":"a16dad58fa5ecd5c2de6aff0a959ffe2592ab591","type":"REF_CONSTRAINT","name":"REF_MIR_CONTACT_INFO_REP_AR_DETAILS","schemaName":"HALODB","sxml":""}