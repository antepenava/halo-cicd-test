-- liquibase formatted sql
-- changeset HALODB:1764329217318 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_trend_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_trend_delete_log_session_id.sql:null:15172bd57d6fe9b5b17f579119c1141068b628e6:create

create index halodb.idx_mir_trend_delete_log_session_id on
    halodb.mir_trend_delete_log (
        session_id
    );

