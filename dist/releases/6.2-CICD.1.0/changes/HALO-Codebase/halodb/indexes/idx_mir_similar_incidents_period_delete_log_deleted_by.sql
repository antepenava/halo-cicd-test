-- liquibase formatted sql
-- changeset HALODB:1764329216656 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_similar_incidents_period_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_similar_incidents_period_delete_log_deleted_by.sql:null:82e1af9e53a8323c72ddcfb6c04c0cf434a3c78e:create

create index halodb.idx_mir_similar_incidents_period_delete_log_deleted_by on
    halodb.mir_similar_incidents_period_delete_log (
        deleted_by
    );

