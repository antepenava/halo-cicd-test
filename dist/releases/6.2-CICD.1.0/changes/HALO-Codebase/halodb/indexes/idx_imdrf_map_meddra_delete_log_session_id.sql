-- liquibase formatted sql
-- changeset HALODB:1764329170350 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_imdrf_map_meddra_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_imdrf_map_meddra_delete_log_session_id.sql:null:e01787971c7093d6455ff6686cd5c8a3c6b662d5:create

create index halodb.idx_imdrf_map_meddra_delete_log_session_id on
    halodb.imdrf_map_meddra_delete_log (
        session_id
    );

