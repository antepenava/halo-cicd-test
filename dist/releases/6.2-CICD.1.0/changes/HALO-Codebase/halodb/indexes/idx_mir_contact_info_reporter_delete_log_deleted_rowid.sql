-- liquibase formatted sql
-- changeset HALODB:1764329204317 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_contact_info_reporter_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_contact_info_reporter_delete_log_deleted_rowid.sql:null:4573a6149e4b091d3f8a27886df6ab1a7fad6290:create

create index halodb.idx_mir_contact_info_reporter_delete_log_deleted_rowid on
    halodb.mir_contact_info_reporter_delete_log (
        deleted_rowid
    );

