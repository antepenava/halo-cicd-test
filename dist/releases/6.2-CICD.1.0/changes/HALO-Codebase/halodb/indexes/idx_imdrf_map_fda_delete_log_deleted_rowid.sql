-- liquibase formatted sql
-- changeset HALODB:1764329169622 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_imdrf_map_fda_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_imdrf_map_fda_delete_log_deleted_rowid.sql:null:e862ab5e4f318f57b9b7a1cb69abfbf59d7f2bd8:create

create index halodb.idx_imdrf_map_fda_delete_log_deleted_rowid on
    halodb.imdrf_map_fda_delete_log (
        deleted_rowid
    );

