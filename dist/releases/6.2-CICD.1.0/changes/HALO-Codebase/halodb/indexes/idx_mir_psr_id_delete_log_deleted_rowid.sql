-- liquibase formatted sql
-- changeset HALODB:1764329214505 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_psr_id_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_psr_id_delete_log_deleted_rowid.sql:null:7b5381b874faf16daf9512f136a0bf7242059154:create

create index halodb.idx_mir_psr_id_delete_log_deleted_rowid on
    halodb.mir_psr_id_delete_log (
        deleted_rowid
    );

