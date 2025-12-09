-- liquibase formatted sql
-- changeset HALODB:1764329631941 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\gom_pdf_annotations_attachment_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/gom_pdf_annotations_attachment_fk.sql:null:9f3fda96d1a4d6830c156281792f466b545f83f3:create

alter table halodb.gom_pdf_annotations
    add constraint gom_pdf_annotations_attachment_fk
        foreign key ( attachment_id )
            references halodb.gom_attachment ( id )
        enable;

