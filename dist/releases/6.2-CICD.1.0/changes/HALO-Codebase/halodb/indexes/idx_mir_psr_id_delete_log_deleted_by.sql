-- liquibase formatted sql
-- changeset HALODB:1764329214440 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_psr_id_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_psr_id_delete_log_deleted_by.sql:null:fdffefd35f2be750bfb396093d3d9a339dba5d5c:create

create index halodb.idx_mir_psr_id_delete_log_deleted_by on
    halodb.mir_psr_id_delete_log (
        deleted_by
    );

