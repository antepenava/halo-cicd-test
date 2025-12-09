alter table halodb.gom_pdf_annotations
    add constraint gom_pdf_annotations_attachment_fk
        foreign key ( attachment_id )
            references halodb.gom_attachment ( id )
        enable;


-- sqlcl_snapshot {"hash":"9f3fda96d1a4d6830c156281792f466b545f83f3","type":"REF_CONSTRAINT","name":"GOM_PDF_ANNOTATIONS_ATTACHMENT_FK","schemaName":"HALODB","sxml":""}