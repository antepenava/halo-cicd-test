-- liquibase formatted sql
-- changeset HALODB:1764329209996 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_fsca_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_fsca_delete_log_session_id.sql:null:abcf1a612053158db8cd2b5224b8ed3aeae31137:create

create index halodb.idx_mir_fsca_delete_log_session_id on
    halodb.mir_fsca_delete_log (
        session_id
    );

