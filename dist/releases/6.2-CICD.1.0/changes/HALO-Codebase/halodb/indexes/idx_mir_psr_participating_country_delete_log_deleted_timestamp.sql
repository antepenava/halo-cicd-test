-- liquibase formatted sql
-- changeset HALODB:1764329214946 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_psr_participating_country_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_psr_participating_country_delete_log_deleted_timestamp.sql:null:d9669c50052c659a88eae323dbf676f012253fc6:create

create index halodb.idx_mir_psr_participating_country_delete_log_deleted_timestamp on
    halodb.mir_psr_participating_country_delete_log (
        deleted_timestamp
    );

