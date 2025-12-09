-- liquibase formatted sql
-- changeset HALODB:1764329111510 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_collection_x_prd_flat_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_collection_x_prd_flat_delete_log_entity_id.sql:null:34c67b7df69b85291f97e515163032cad3cea5ac:create

create index halodb.idx_gom_collection_x_prd_flat_delete_log_entity_id on
    halodb.gom_collection_x_prd_flat_delete_log (
        entity_id
    );

