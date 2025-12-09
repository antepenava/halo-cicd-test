-- liquibase formatted sql
-- changeset HALODB:1764329129448 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_event_listedness_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_event_listedness_delete_log_deleted_rowid.sql:null:379aa489590899c2f9a766643937c34280e5bf99:create

create index halodb.idx_gom_event_listedness_delete_log_deleted_rowid on
    halodb.gom_event_listedness_delete_log (
        deleted_rowid
    );

