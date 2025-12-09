-- liquibase formatted sql
-- changeset HALODB:1764329111986 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_collection_x_prd_flat_mr.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_collection_x_prd_flat_mr.sql:null:fa8de3d9a23749735af4c2fea11ae6978e22bd71:create

create index halodb.idx_gom_collection_x_prd_flat_mr on
    halodb.gom_collection_x_prd_flat (
        master_id,
        revision
    );

