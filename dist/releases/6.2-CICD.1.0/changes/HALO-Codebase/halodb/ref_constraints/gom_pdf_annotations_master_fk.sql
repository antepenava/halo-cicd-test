-- liquibase formatted sql
-- changeset HALODB:1764329631997 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\gom_pdf_annotations_master_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/gom_pdf_annotations_master_fk.sql:null:69f0b22ce7b25750118fc0968c74e21d002489aa:create

alter table halodb.gom_pdf_annotations
    add constraint gom_pdf_annotations_master_fk
        foreign key ( master_id,
                      revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
        disable;

