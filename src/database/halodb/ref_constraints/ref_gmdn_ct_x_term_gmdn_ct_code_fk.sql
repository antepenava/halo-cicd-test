alter table halodb.gmdn_ct_x_term
    add constraint ref_gmdn_ct_x_term_gmdn_ct_code_fk
        foreign key ( gmdn_ct_code )
            references halodb.gmdn_ct ( gmdn_ct_code )
        enable;


-- sqlcl_snapshot {"hash":"b305528f99eb91c06ca90664c7c8ef6c26e9ccf1","type":"REF_CONSTRAINT","name":"REF_GMDN_CT_X_TERM_GMDN_CT_CODE_FK","schemaName":"HALODB","sxml":""}