-- liquibase formatted sql
-- changeset HALODB:1764329106710 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gmdn_x_collection_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gmdn_x_collection_delete_log_entity_id.sql:null:657159c2329f95068a96552c2f3947828e4ab79e:create

create index halodb.idx_gmdn_x_collection_delete_log_entity_id on
    halodb.gmdn_x_collection_delete_log (
        entity_id
    );

