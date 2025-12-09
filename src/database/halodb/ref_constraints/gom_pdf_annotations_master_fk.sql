alter table halodb.gom_pdf_annotations
    add constraint gom_pdf_annotations_master_fk
        foreign key ( master_id,
                      revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
        disable;


-- sqlcl_snapshot {"hash":"69f0b22ce7b25750118fc0968c74e21d002489aa","type":"REF_CONSTRAINT","name":"GOM_PDF_ANNOTATIONS_MASTER_FK","schemaName":"HALODB","sxml":""}