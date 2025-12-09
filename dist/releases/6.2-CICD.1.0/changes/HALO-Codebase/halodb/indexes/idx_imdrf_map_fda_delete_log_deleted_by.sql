-- liquibase formatted sql
-- changeset HALODB:1764329169566 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_imdrf_map_fda_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_imdrf_map_fda_delete_log_deleted_by.sql:null:c9cfebf2b0282d379672aa7cfa864d8f9e84c653:create

create index halodb.idx_imdrf_map_fda_delete_log_deleted_by on
    halodb.imdrf_map_fda_delete_log (
        deleted_by
    );

