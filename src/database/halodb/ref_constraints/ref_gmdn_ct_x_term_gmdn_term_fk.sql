alter table halodb.gmdn_ct_x_term
    add constraint ref_gmdn_ct_x_term_gmdn_term_fk
        foreign key ( gmdn_code )
            references halodb.gmdn_term ( gmdn_code )
        enable;


-- sqlcl_snapshot {"hash":"0912654facf11f37e57f4054cfb79ea39192fc36","type":"REF_CONSTRAINT","name":"REF_GMDN_CT_X_TERM_GMDN_TERM_FK","schemaName":"HALODB","sxml":""}