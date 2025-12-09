-- liquibase formatted sql
-- changeset HALODB:1764329204250 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_contact_info_reporter_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_contact_info_reporter_delete_log_deleted_by.sql:null:0f8785ba2a5167d2623fb0af96aa23bc5e20563d:create

create index halodb.idx_mir_contact_info_reporter_delete_log_deleted_by on
    halodb.mir_contact_info_reporter_delete_log (
        deleted_by
    );

