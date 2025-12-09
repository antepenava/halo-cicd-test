alter table halodb.psr_batch
    add constraint ref_psr_batch_reporter_details_fk
        foreign key ( mir_reporter_details_id )
            references halodb.mir_reporter_details ( mir_reporter_details_id )
        enable;


-- sqlcl_snapshot {"hash":"6459547d6f5bfc9cc68775fbaf8edc116752d340","type":"REF_CONSTRAINT","name":"REF_PSR_BATCH_REPORTER_DETAILS_FK","schemaName":"HALODB","sxml":""}