-- liquibase formatted sql
-- changeset HALODB:1764329129365 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_event_listedness_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_event_listedness_delete_log_deleted_by.sql:null:d49be986e634cd56215a2816807b9a730e305f17:create

create index halodb.idx_gom_event_listedness_delete_log_deleted_by on
    halodb.gom_event_listedness_delete_log (
        deleted_by
    );

