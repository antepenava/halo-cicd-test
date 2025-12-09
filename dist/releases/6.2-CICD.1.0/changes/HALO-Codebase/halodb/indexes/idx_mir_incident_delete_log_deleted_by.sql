-- liquibase formatted sql
-- changeset HALODB:1764329210213 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_incident_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_incident_delete_log_deleted_by.sql:null:821ad74c5f3f0a6eeef75dd6826d762276071fbe:create

create index halodb.idx_mir_incident_delete_log_deleted_by on
    halodb.mir_incident_delete_log (
        deleted_by
    );

