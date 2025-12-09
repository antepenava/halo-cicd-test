-- liquibase formatted sql
-- changeset HALODB:1764329216943 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_similar_incidents_period_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_similar_incidents_period_delete_log_session_id.sql:null:f3cd8e41218ca26aa57a261ff15f40e3c2497c20:create

create index halodb.idx_mir_similar_incidents_period_delete_log_session_id on
    halodb.mir_similar_incidents_period_delete_log (
        session_id
    );

