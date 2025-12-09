alter table halodb.psr_batch
    add constraint ref_psr_batch_psr_approval_fk
        foreign key ( psr_approval_id )
            references halodb.psr_approval ( psr_approval_id )
        enable;


-- sqlcl_snapshot {"hash":"2312ca4639427ca1f0f20a34b82a266fb43f7ea7","type":"REF_CONSTRAINT","name":"REF_PSR_BATCH_PSR_APPROVAL_FK","schemaName":"HALODB","sxml":""}