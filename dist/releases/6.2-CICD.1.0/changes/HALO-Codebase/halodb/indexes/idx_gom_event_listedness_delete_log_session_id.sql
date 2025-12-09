-- liquibase formatted sql
-- changeset HALODB:1764329129667 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_event_listedness_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_event_listedness_delete_log_session_id.sql:null:4bab72823704eeb17cd4219fb8e6a05c67e51ba0:create

create index halodb.idx_gom_event_listedness_delete_log_session_id on
    halodb.gom_event_listedness_delete_log (
        session_id
    );

