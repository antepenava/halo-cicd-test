-- liquibase formatted sql
-- changeset HALODB:1764329216111 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_similar_incidents_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_similar_incidents_delete_log_deleted_timestamp.sql:null:4fcfd2b910b444def52f5a17423938ed44f9db59:create

create index halodb.idx_mir_similar_incidents_delete_log_deleted_timestamp on
    halodb.mir_similar_incidents_delete_log (
        deleted_timestamp
    );

