alter table halodb.gom_process_master_x_study_reg
    add constraint gom_process_master_x_study_reg_fk
        foreign key ( master_id,
                      revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
                on delete cascade
        disable;


-- sqlcl_snapshot {"hash":"1c05c831b4a562f012867a5e36b958e73ac3b11e","type":"REF_CONSTRAINT","name":"GOM_PROCESS_MASTER_X_STUDY_REG_FK","schemaName":"HALODB","sxml":""}