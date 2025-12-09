-- liquibase formatted sql
-- changeset HALODB:1764329111771 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_collection_x_prd_flat_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_collection_x_prd_flat_entity_id.sql:null:4b79f8e4402f2936f1e899d72fbd5ece12120b41:create

create index halodb.idx_gom_collection_x_prd_flat_entity_id on
    halodb.gom_collection_x_prd_flat (
        entity_id
    );

