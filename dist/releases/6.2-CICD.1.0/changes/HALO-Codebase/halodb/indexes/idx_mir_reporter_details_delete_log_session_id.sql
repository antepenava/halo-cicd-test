-- liquibase formatted sql
-- changeset HALODB:1764329215457 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_reporter_details_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_reporter_details_delete_log_session_id.sql:null:45be66d934d86d533ff374d8c29a8037c1342db2:create

create index halodb.idx_mir_reporter_details_delete_log_session_id on
    halodb.mir_reporter_details_delete_log (
        session_id
    );

