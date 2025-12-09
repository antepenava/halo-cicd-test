-- liquibase formatted sql
-- changeset HALODB:1764329215320 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_reporter_details_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_reporter_details_delete_log_deleted_timestamp.sql:null:751f3a8ccdd88223210abb4e9eee8274bb205774:create

create index halodb.idx_mir_reporter_details_delete_log_deleted_timestamp on
    halodb.mir_reporter_details_delete_log (
        deleted_timestamp
    );

