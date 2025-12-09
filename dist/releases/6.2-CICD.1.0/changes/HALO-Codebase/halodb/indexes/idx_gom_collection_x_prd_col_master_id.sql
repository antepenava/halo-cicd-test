-- liquibase formatted sql
-- changeset HALODB:1764329110874 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_collection_x_prd_col_master_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_collection_x_prd_col_master_id.sql:null:ebdd9ccd0c4b606b1dca98d4b853ace8e1b66c78:create

create index halodb.idx_gom_collection_x_prd_col_master_id on
    halodb.gom_collection_x_prd (
        master_id,
        revision,
        member_collection_master_id
    );

