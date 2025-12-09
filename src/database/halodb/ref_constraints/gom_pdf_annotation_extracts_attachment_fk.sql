alter table halodb.gom_pdf_annotation_extracts
    add constraint gom_pdf_annotation_extracts_attachment_fk
        foreign key ( attachment_id )
            references halodb.gom_attachment ( id )
        enable;


-- sqlcl_snapshot {"hash":"037dd25a7decfcb17204ffc83ff29958a6b4657a","type":"REF_CONSTRAINT","name":"GOM_PDF_ANNOTATION_EXTRACTS_ATTACHMENT_FK","schemaName":"HALODB","sxml":""}