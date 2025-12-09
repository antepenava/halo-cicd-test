-- liquibase formatted sql
-- changeset HALODB:1764329113911 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_dev_si_period_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_dev_si_period_delete_log_deleted_rowid.sql:null:b58de551bdb2002edee43ca01650f98a62466b41:create

create index halodb.idx_gom_dev_si_period_delete_log_deleted_rowid on
    halodb.gom_dev_si_period_delete_log (
        deleted_rowid
    );

