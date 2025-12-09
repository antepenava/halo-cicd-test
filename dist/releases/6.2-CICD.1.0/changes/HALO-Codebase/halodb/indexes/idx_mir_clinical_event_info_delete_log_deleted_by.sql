-- liquibase formatted sql
-- changeset HALODB:1764329203716 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_clinical_event_info_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_clinical_event_info_delete_log_deleted_by.sql:null:3eafa002d2b9ce81610e24f0e91a85bb12179271:create

create index halodb.idx_mir_clinical_event_info_delete_log_deleted_by on
    halodb.mir_clinical_event_info_delete_log (
        deleted_by
    );

