-- liquibase formatted sql
-- changeset HALODB:1764329214564 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_psr_id_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_psr_id_delete_log_deleted_timestamp.sql:null:21d3ac18c5f0074733bf343b2cf263ad2c2b6380:create

create index halodb.idx_mir_psr_id_delete_log_deleted_timestamp on
    halodb.mir_psr_id_delete_log (
        deleted_timestamp
    );

