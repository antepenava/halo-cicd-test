-- liquibase formatted sql
-- changeset HALODB:1764329203350 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_clinical_event_info_code_choice_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_clinical_event_info_code_choice_delete_log_deleted_rowid.sql:null:06866138fb841dc4a5297032ac1f128322f418e5:create

create index halodb.idx_mir_clinical_event_info_code_choice_delete_log_deleted_rowid on
    halodb.mir_clinical_event_info_code_choice_delete_log (
        deleted_rowid
    );

