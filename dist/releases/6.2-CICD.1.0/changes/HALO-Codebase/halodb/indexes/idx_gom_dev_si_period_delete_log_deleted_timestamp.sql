-- liquibase formatted sql
-- changeset HALODB:1764329113977 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_dev_si_period_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_dev_si_period_delete_log_deleted_timestamp.sql:null:099642816c627f8330884f444ed7c649b1abc9fd:create

create index halodb.idx_gom_dev_si_period_delete_log_deleted_timestamp on
    halodb.gom_dev_si_period_delete_log (
        deleted_timestamp
    );

