-- liquibase formatted sql
-- changeset HALODB:1764329216044 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_similar_incidents_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_similar_incidents_delete_log_deleted_rowid.sql:null:d9840a26237366b169a4cffe51d556cec120ce6c:create

create index halodb.idx_mir_similar_incidents_delete_log_deleted_rowid on
    halodb.mir_similar_incidents_delete_log (
        deleted_rowid
    );

