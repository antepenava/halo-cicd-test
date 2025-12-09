-- liquibase formatted sql
-- changeset HALODB:1764329216801 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_similar_incidents_period_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_similar_incidents_period_delete_log_deleted_timestamp.sql:null:159a252cd7e6a7a44a57fd6f5ed34d0cab72092c:create

create index halodb.idx_mir_similar_incidents_period_delete_log_deleted_timestamp on
    halodb.mir_similar_incidents_period_delete_log (
        deleted_timestamp
    );

