-- liquibase formatted sql
-- changeset HALODB:1764329143428 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_study_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_study_delete_log_session_id.sql:null:bcf25d3c8bfc47b2de5426761073bbcbecf401b0:create

create index halodb.idx_gom_study_delete_log_session_id on
    halodb.gom_study_delete_log (
        session_id
    );

