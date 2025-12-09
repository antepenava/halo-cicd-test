-- liquibase formatted sql
-- changeset HALODB:1764329637855 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_psr_batch_reporter_details_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_psr_batch_reporter_details_fk.sql:null:6459547d6f5bfc9cc68775fbaf8edc116752d340:create

alter table halodb.psr_batch
    add constraint ref_psr_batch_reporter_details_fk
        foreign key ( mir_reporter_details_id )
            references halodb.mir_reporter_details ( mir_reporter_details_id )
        enable;

