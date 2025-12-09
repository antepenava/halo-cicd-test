-- liquibase formatted sql
-- changeset HALODB:1764329111101 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_collection_x_prd_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_collection_x_prd_delete_log_entity_id.sql:null:b26627013c8e68a7ef090c222ab23d998d06a348:create

create index halodb.idx_gom_collection_x_prd_delete_log_entity_id on
    halodb.gom_collection_x_prd_delete_log (
        entity_id
    );

