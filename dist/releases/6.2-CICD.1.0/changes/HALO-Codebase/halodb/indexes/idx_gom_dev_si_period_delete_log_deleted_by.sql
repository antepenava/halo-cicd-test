-- liquibase formatted sql
-- changeset HALODB:1764329113846 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_dev_si_period_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_dev_si_period_delete_log_deleted_by.sql:null:f880054a93ad591d33f8946435b392338771ee15:create

create index halodb.idx_gom_dev_si_period_delete_log_deleted_by on
    halodb.gom_dev_si_period_delete_log (
        deleted_by
    );

