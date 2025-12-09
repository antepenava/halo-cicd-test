-- liquibase formatted sql
-- changeset HALODB:1764329204383 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_contact_info_reporter_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_contact_info_reporter_delete_log_deleted_timestamp.sql:null:32c3b1158e44cf5d335bf727ed35d753000fb147:create

create index halodb.idx_mir_contact_info_reporter_delete_log_deleted_timestamp on
    halodb.mir_contact_info_reporter_delete_log (
        deleted_timestamp
    );

