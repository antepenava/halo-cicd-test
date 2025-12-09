-- liquibase formatted sql
-- changeset HALODB:1764329128898 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_event_adjudication_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_event_adjudication_delete_log_deleted_timestamp.sql:null:08dfb655c5aa5f07a60b7afe46e1afa6da84284a:create

create index halodb.idx_gom_event_adjudication_delete_log_deleted_timestamp on
    halodb.gom_event_adjudication_delete_log (
        deleted_timestamp
    );

