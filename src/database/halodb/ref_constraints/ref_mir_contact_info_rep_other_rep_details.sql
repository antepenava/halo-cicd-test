alter table halodb.mir_contact_info_reporter
    add constraint ref_mir_contact_info_rep_other_rep_details
        foreign key ( mir_contact_info_other_rep_details_id )
            references halodb.mir_reporter_details ( mir_reporter_details_id )
        enable;


-- sqlcl_snapshot {"hash":"d685c758b656b368bef6e364c73ae469bd331592","type":"REF_CONSTRAINT","name":"REF_MIR_CONTACT_INFO_REP_OTHER_REP_DETAILS","schemaName":"HALODB","sxml":""}