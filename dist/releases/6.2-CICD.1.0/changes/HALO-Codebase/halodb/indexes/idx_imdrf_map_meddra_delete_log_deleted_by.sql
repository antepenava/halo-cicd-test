-- liquibase formatted sql
-- changeset HALODB:1764329170101 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_imdrf_map_meddra_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_imdrf_map_meddra_delete_log_deleted_by.sql:null:d177efff4a609db657f3399476a1ea0211fae2d2:create

create index halodb.idx_imdrf_map_meddra_delete_log_deleted_by on
    halodb.imdrf_map_meddra_delete_log (
        deleted_by
    );

