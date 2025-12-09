-- liquibase formatted sql
-- changeset HALODB:1764329204518 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_contact_info_reporter_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_contact_info_reporter_delete_log_session_id.sql:null:800a5b90b9e845c7d28b09791946c2b9227c1388:create

create index halodb.idx_mir_contact_info_reporter_delete_log_session_id on
    halodb.mir_contact_info_reporter_delete_log (
        session_id
    );

