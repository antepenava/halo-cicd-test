alter table halodb.psr_approval
    add constraint ref_psr_approval_reporter_details_fk
        foreign key ( mir_reporter_details_id )
            references halodb.mir_reporter_details ( mir_reporter_details_id )
        enable;


-- sqlcl_snapshot {"hash":"b1d0c6c8e9a40eab396f70e39fa25b07c3148985","type":"REF_CONSTRAINT","name":"REF_PSR_APPROVAL_REPORTER_DETAILS_FK","schemaName":"HALODB","sxml":""}