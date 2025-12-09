-- liquibase formatted sql
-- changeset HALODB:1764329252958 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_trend_batch_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_trend_batch_delete_log_session_id.sql:null:bf12d04ad67b9f0b1c864752d0bf3870b181859e:create

create index halodb.idx_trend_batch_delete_log_session_id on
    halodb.trend_batch_delete_log (
        session_id
    );

