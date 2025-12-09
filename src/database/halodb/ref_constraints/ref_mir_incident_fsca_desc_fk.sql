alter table halodb.mir_incident
    add constraint ref_mir_incident_fsca_desc_fk
        foreign key ( mir_fsca_id )
            references halodb.mir_fsca ( mir_fsca_id )
        enable;


-- sqlcl_snapshot {"hash":"6df0320be44ca3e55c7cceabb8934ef58cce9dd8","type":"REF_CONSTRAINT","name":"REF_MIR_INCIDENT_FSCA_DESC_FK","schemaName":"HALODB","sxml":""}