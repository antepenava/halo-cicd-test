-- liquibase formatted sql
-- changeset HALODB:1764329216733 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_similar_incidents_period_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_similar_incidents_period_delete_log_deleted_rowid.sql:null:4a74c89e640ae03738f56a549090388ff0b226d5:create

create index halodb.idx_mir_similar_incidents_period_delete_log_deleted_rowid on
    halodb.mir_similar_incidents_period_delete_log (
        deleted_rowid
    );

