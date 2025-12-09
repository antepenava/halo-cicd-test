alter table halodb.mir_contact_info_reporter
    add constraint ref_mir_contact_info_reporter_mfr_rep_details
        foreign key ( mir_contact_info_mfr_rep_details_id )
            references halodb.mir_reporter_details ( mir_reporter_details_id )
        enable;


-- sqlcl_snapshot {"hash":"5514025911ca6d4712869a049b463aebaec202a5","type":"REF_CONSTRAINT","name":"REF_MIR_CONTACT_INFO_REPORTER_MFR_REP_DETAILS","schemaName":"HALODB","sxml":""}