-- liquibase formatted sql
-- changeset HALODB:1764329631883 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\gom_pdf_annotation_extracts_attachment_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/gom_pdf_annotation_extracts_attachment_fk.sql:null:037dd25a7decfcb17204ffc83ff29958a6b4657a:create

alter table halodb.gom_pdf_annotation_extracts
    add constraint gom_pdf_annotation_extracts_attachment_fk
        foreign key ( attachment_id )
            references halodb.gom_attachment ( id )
        enable;

