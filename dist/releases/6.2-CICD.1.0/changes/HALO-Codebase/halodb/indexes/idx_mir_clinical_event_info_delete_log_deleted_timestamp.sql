-- liquibase formatted sql
-- changeset HALODB:1764329203829 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_clinical_event_info_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_clinical_event_info_delete_log_deleted_timestamp.sql:null:9622b2b0e46bd572115fbc11692b1ddd88c33f6d:create

create index halodb.idx_mir_clinical_event_info_delete_log_deleted_timestamp on
    halodb.mir_clinical_event_info_delete_log (
        deleted_timestamp
    );

