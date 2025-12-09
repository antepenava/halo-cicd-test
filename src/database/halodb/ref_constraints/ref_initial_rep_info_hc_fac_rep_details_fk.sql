alter table halodb.mir_initial_reporter_info
    add constraint ref_initial_rep_info_hc_fac_rep_details_fk
        foreign key ( mir_reporter_details_id )
            references halodb.mir_reporter_details ( mir_reporter_details_id )
        enable;


-- sqlcl_snapshot {"hash":"b7f60c734f412429e43b6a321d06b8fd6856f63a","type":"REF_CONSTRAINT","name":"REF_INITIAL_REP_INFO_HC_FAC_REP_DETAILS_FK","schemaName":"HALODB","sxml":""}