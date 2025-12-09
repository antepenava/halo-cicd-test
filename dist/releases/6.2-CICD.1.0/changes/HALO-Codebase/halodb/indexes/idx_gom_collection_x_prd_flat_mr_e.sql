-- liquibase formatted sql
-- changeset HALODB:1764329112061 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_collection_x_prd_flat_mr_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_collection_x_prd_flat_mr_e.sql:null:fe5164ea1f0d898840bf535f28770c62e67e7104:create

create index halodb.idx_gom_collection_x_prd_flat_mr_e on
    halodb.gom_collection_x_prd_flat (
        master_id,
        revision,
        entity_id
    );

