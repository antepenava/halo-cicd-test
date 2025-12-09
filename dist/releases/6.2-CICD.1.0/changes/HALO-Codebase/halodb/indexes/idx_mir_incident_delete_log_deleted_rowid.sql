-- liquibase formatted sql
-- changeset HALODB:1764329210263 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_incident_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_incident_delete_log_deleted_rowid.sql:null:40d72b76a897934427670055f434b725751091a7:create

create index halodb.idx_mir_incident_delete_log_deleted_rowid on
    halodb.mir_incident_delete_log (
        deleted_rowid
    );

