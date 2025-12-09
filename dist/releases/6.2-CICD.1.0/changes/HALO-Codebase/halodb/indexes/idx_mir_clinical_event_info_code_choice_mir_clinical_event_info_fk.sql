-- liquibase formatted sql
-- changeset HALODB:1764329203655 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_clinical_event_info_code_choice_mir_clinical_event_info_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_clinical_event_info_code_choice_mir_clinical_event_info_fk.sql:null:11e9d8a2f18f3e3e2274cda2dcc5700acffa06e8:create

create index halodb.idx_mir_clinical_event_info_code_choice_mir_clinical_event_info_fk on
    halodb.mir_clinical_event_info_code_choice (
        mir_clinical_event_info_id
    );

