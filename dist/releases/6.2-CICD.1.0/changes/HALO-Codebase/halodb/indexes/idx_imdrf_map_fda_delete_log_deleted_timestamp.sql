-- liquibase formatted sql
-- changeset HALODB:1764329169683 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_imdrf_map_fda_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_imdrf_map_fda_delete_log_deleted_timestamp.sql:null:1cb5e3058017b37af1c0dc149134218598054ef9:create

create index halodb.idx_imdrf_map_fda_delete_log_deleted_timestamp on
    halodb.imdrf_map_fda_delete_log (
        deleted_timestamp
    );

