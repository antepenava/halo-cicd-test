-- liquibase formatted sql
-- changeset HALODB:1764329170223 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_imdrf_map_meddra_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_imdrf_map_meddra_delete_log_deleted_timestamp.sql:null:2a7c2b4d3a8cbd3147d69cde8a312d06bfdefdc6:create

create index halodb.idx_imdrf_map_meddra_delete_log_deleted_timestamp on
    halodb.imdrf_map_meddra_delete_log (
        deleted_timestamp
    );

