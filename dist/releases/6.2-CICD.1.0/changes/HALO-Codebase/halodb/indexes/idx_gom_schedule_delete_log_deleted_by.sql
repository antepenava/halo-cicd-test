-- liquibase formatted sql
-- changeset HALODB:1764329142163 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_schedule_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_schedule_delete_log_deleted_by.sql:null:c1616038614c21fe91e9d3b56200beaaded5ae52:create

create index halodb.idx_gom_schedule_delete_log_deleted_by on
    halodb.gom_schedule_delete_log (
        deleted_by
    );

