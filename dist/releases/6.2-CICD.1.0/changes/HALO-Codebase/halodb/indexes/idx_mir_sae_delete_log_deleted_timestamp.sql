-- liquibase formatted sql
-- changeset HALODB:1764329215715 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_sae_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_sae_delete_log_deleted_timestamp.sql:null:691927d8c46d2a5ccde65868b54779df65bb12c2:create

create index halodb.idx_mir_sae_delete_log_deleted_timestamp on
    halodb.mir_sae_delete_log (
        deleted_timestamp
    );

