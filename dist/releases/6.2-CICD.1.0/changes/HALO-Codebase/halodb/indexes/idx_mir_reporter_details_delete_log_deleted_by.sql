-- liquibase formatted sql
-- changeset HALODB:1764329215193 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_reporter_details_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_reporter_details_delete_log_deleted_by.sql:null:3cf2a890fdfcc6a8f7939e186bd332fca78b2a56:create

create index halodb.idx_mir_reporter_details_delete_log_deleted_by on
    halodb.mir_reporter_details_delete_log (
        deleted_by
    );

