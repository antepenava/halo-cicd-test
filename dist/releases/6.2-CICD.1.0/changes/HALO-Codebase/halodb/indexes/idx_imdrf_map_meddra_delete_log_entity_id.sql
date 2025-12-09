-- liquibase formatted sql
-- changeset HALODB:1764329170285 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_imdrf_map_meddra_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_imdrf_map_meddra_delete_log_entity_id.sql:null:a2def82e75b9d382a279118200e4ca8a14e90a88:create

create index halodb.idx_imdrf_map_meddra_delete_log_entity_id on
    halodb.imdrf_map_meddra_delete_log (
        entity_id
    );

