alter table halodb.mir_admin_info
    add constraint ref_mir_admin_info_contact_info_mfr_rep
        foreign key ( mir_contact_info_rep_mfr_id )
            references halodb.mir_contact_info_reporter ( mir_contact_info_reporter_id )
        enable;


-- sqlcl_snapshot {"hash":"734fe802c669fa2a31dea1b4f6500ea348e872a4","type":"REF_CONSTRAINT","name":"REF_MIR_ADMIN_INFO_CONTACT_INFO_MFR_REP","schemaName":"HALODB","sxml":""}