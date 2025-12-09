-- liquibase formatted sql
-- changeset HALODB:1764329214824 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_psr_participating_country_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_psr_participating_country_delete_log_deleted_by.sql:null:426e71cf12a25ac4554e89162f19fb5420511dd5:create

create index halodb.idx_mir_psr_participating_country_delete_log_deleted_by on
    halodb.mir_psr_participating_country_delete_log (
        deleted_by
    );

