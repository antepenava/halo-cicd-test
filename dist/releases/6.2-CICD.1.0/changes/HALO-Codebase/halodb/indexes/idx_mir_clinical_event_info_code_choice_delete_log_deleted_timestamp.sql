-- liquibase formatted sql
-- changeset HALODB:1764329203413 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_clinical_event_info_code_choice_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_clinical_event_info_code_choice_delete_log_deleted_timestamp.sql:null:f4420719d61cc6db55b27452035869865d714cf4:create

create index halodb.idx_mir_clinical_event_info_code_choice_delete_log_deleted_timestamp on
    halodb.mir_clinical_event_info_code_choice_delete_log (
        deleted_timestamp
    );

