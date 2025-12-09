-- liquibase formatted sql
-- changeset HALODB:1764329215580 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_sae_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_sae_delete_log_deleted_by.sql:null:9ee10298328a33863ebf85b19cb8c3291844cf12:create

create index halodb.idx_mir_sae_delete_log_deleted_by on
    halodb.mir_sae_delete_log (
        deleted_by
    );

