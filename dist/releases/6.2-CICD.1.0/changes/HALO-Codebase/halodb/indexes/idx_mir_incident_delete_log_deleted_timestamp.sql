-- liquibase formatted sql
-- changeset HALODB:1764329210317 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_incident_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_incident_delete_log_deleted_timestamp.sql:null:43b7cfc09941bd8b40457c614e4644492bac1040:create

create index halodb.idx_mir_incident_delete_log_deleted_timestamp on
    halodb.mir_incident_delete_log (
        deleted_timestamp
    );

