-- liquibase formatted sql
-- changeset HALODB:1764329169740 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_imdrf_map_fda_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_imdrf_map_fda_delete_log_entity_id.sql:null:9769e337e87ca712e938777d69728d0fb7e4fb05:create

create index halodb.idx_imdrf_map_fda_delete_log_entity_id on
    halodb.imdrf_map_fda_delete_log (
        entity_id
    );

