-- liquibase formatted sql
-- changeset HALODB:1764329210427 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_incident_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_incident_delete_log_session_id.sql:null:aefcc75592ca7359f0e15cb8a499322d0dfe231e:create

create index halodb.idx_mir_incident_delete_log_session_id on
    halodb.mir_incident_delete_log (
        session_id
    );

