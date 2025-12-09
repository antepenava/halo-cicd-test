-- liquibase formatted sql
-- changeset HALODB:1764329169373 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_imdrf_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_imdrf_delete_log_session_id.sql:null:22eb630a061da2f7a4bee94fdf5d80a1eb6776cb:create

create index halodb.idx_imdrf_delete_log_session_id on
    halodb.imdrf_delete_log (
        session_id
    );

