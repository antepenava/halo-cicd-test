alter table halodb.mir_admin_info
    add constraint ref_mir_admin_info_contact_info_other_rep
        foreign key ( mir_contact_info_rep_other_id )
            references halodb.mir_contact_info_reporter ( mir_contact_info_reporter_id )
        enable;


-- sqlcl_snapshot {"hash":"65b402ff7c704d196a3bdfb481284691707db2c7","type":"REF_CONSTRAINT","name":"REF_MIR_ADMIN_INFO_CONTACT_INFO_OTHER_REP","schemaName":"HALODB","sxml":""}