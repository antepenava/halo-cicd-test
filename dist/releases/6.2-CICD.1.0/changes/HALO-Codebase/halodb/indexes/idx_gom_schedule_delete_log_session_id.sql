-- liquibase formatted sql
-- changeset HALODB:1764329142410 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_schedule_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_schedule_delete_log_session_id.sql:null:3c7eaf66fd28a8a104a180ac42370cfcc7952492:create

create index halodb.idx_gom_schedule_delete_log_session_id on
    halodb.gom_schedule_delete_log (
        session_id
    );

