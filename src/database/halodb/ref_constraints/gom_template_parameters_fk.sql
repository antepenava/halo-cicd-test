alter table halodb.gom_template_parameters
    add constraint gom_template_parameters_fk
        foreign key ( template_id )
            references halodb.gom_templates ( id )
                on delete cascade
        enable;


-- sqlcl_snapshot {"hash":"bd2325ffa760f0f2b060f5d5c672eca3d57f069a","type":"REF_CONSTRAINT","name":"GOM_TEMPLATE_PARAMETERS_FK","schemaName":"HALODB","sxml":""}