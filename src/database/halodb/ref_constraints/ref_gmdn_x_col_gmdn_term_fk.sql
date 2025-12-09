alter table halodb.gmdn_x_collection
    add constraint ref_gmdn_x_col_gmdn_term_fk
        foreign key ( gmdn_code )
            references halodb.gmdn_term ( gmdn_code )
        enable;


-- sqlcl_snapshot {"hash":"2c4fb5a01d3726212ad1266ecc437c728875675e","type":"REF_CONSTRAINT","name":"REF_GMDN_X_COL_GMDN_TERM_FK","schemaName":"HALODB","sxml":""}