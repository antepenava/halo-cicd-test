-- liquibase formatted sql
-- changeset HALODB:1764329213430 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_patient_info_code_choice_patient_info_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_patient_info_code_choice_patient_info_fk.sql:null:a3f591544bb0a25a68650bd607c5dea81f819e0d:create

create index halodb.idx_mir_patient_info_code_choice_patient_info_fk on
    halodb.mir_patient_info_code_choice (
        mir_patient_info_id
    );

