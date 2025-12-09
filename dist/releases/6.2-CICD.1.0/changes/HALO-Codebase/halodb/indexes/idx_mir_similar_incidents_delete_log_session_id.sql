-- liquibase formatted sql
-- changeset HALODB:1764329216259 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_similar_incidents_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_similar_incidents_delete_log_session_id.sql:null:617d5e10962a9ce397f3508c54f5ef917d6d761a:create

create index halodb.idx_mir_similar_incidents_delete_log_session_id on
    halodb.mir_similar_incidents_delete_log (
        session_id
    );

