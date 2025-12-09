alter table halodb.gom_orgentity_x_orgentity
    add constraint gom_orgentity_x_orgentity_fk
        foreign key ( oxo_orgentity_id,
                      oxo_orgentity_revision )
            references halodb.gom_orgentities ( orgentities_id,
                                                revision )
                on delete cascade
        disable;


-- sqlcl_snapshot {"hash":"00856a54c7b3e49732262ac48085ec54dd8cad11","type":"REF_CONSTRAINT","name":"GOM_ORGENTITY_X_ORGENTITY_FK","schemaName":"HALODB","sxml":""}