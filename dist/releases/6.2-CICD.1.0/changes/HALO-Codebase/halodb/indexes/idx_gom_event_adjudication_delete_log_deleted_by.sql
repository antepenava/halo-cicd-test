-- liquibase formatted sql
-- changeset HALODB:1764329128759 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_event_adjudication_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_event_adjudication_delete_log_deleted_by.sql:null:69c3a26d57eb99bae279adb66140d8f46002e833:create

create index halodb.idx_gom_event_adjudication_delete_log_deleted_by on
    halodb.gom_event_adjudication_delete_log (
        deleted_by
    );

