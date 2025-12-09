-- liquibase formatted sql
-- changeset HALODB:1764329203775 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_clinical_event_info_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_clinical_event_info_delete_log_deleted_rowid.sql:null:5399ac48f6166f2f13cebb72b0ed8e2a58b9c0b9:create

create index halodb.idx_mir_clinical_event_info_delete_log_deleted_rowid on
    halodb.mir_clinical_event_info_delete_log (
        deleted_rowid
    );

