-- liquibase formatted sql
-- changeset HALODB:1764329215969 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_similar_incidents_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_similar_incidents_delete_log_deleted_by.sql:null:c4ec5cd5c2bdc9f27726a7a6548ce72f27fb1e29:create

create index halodb.idx_mir_similar_incidents_delete_log_deleted_by on
    halodb.mir_similar_incidents_delete_log (
        deleted_by
    );

