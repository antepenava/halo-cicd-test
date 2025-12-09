-- liquibase formatted sql
-- changeset HALODB:1764329169801 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_imdrf_map_fda_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_imdrf_map_fda_delete_log_session_id.sql:null:977719717e56ec92dd14c319d70fd6c10417dfd7:create

create index halodb.idx_imdrf_map_fda_delete_log_session_id on
    halodb.imdrf_map_fda_delete_log (
        session_id
    );

