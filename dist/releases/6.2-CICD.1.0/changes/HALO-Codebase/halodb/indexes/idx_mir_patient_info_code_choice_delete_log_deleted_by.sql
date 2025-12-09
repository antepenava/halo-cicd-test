-- liquibase formatted sql
-- changeset HALODB:1764329213119 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_patient_info_code_choice_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_patient_info_code_choice_delete_log_deleted_by.sql:null:01ffa408d8065a04ecfe21053c1f8e678ca218a8:create

create index halodb.idx_mir_patient_info_code_choice_delete_log_deleted_by on
    halodb.mir_patient_info_code_choice_delete_log (
        deleted_by
    );

