alter table halodb.mir_admin_info
    add constraint ref_mir_admin_info_contact_info_auth_rep
        foreign key ( mir_contact_info_rep_ar_id )
            references halodb.mir_contact_info_reporter ( mir_contact_info_reporter_id )
        enable;


-- sqlcl_snapshot {"hash":"2091a6f8d28c0a464783caf5ad1774655a9ae6f5","type":"REF_CONSTRAINT","name":"REF_MIR_ADMIN_INFO_CONTACT_INFO_AUTH_REP","schemaName":"HALODB","sxml":""}