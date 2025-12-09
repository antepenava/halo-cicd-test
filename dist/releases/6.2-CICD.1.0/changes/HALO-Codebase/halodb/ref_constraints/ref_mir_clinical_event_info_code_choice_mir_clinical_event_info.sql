-- liquibase formatted sql
-- changeset HALODB:1764329634814 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_mir_clinical_event_info_code_choice_mir_clinical_event_info.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_mir_clinical_event_info_code_choice_mir_clinical_event_info.sql:null:6b78b54a124bf40ab0238adaae341859b7f6f995:create

alter table halodb.mir_clinical_event_info_code_choice
    add constraint ref_mir_clinical_event_info_code_choice_mir_clinical_event_info
        foreign key ( mir_clinical_event_info_id )
            references halodb.mir_clinical_event_info ( mir_clinical_event_info_id )
        enable;

