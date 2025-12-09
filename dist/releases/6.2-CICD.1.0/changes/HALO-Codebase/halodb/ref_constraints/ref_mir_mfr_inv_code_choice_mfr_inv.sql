-- liquibase formatted sql
-- changeset HALODB:1764329635620 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_mir_mfr_inv_code_choice_mfr_inv.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_mir_mfr_inv_code_choice_mfr_inv.sql:null:ce114483808d42a5b3830c83691249e14194653b:create

alter table halodb.mir_mfr_inv_code_choice
    add constraint ref_mir_mfr_inv_code_choice_mfr_inv
        foreign key ( mir_mfr_investigation_id )
            references halodb.mir_mfr_investigation ( mir_mfr_investigation_id )
        enable;

