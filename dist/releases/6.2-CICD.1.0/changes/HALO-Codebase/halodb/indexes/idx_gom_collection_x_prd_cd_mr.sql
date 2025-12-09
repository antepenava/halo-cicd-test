-- liquibase formatted sql
-- changeset HALODB:1764329110744 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_collection_x_prd_cd_mr.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_collection_x_prd_cd_mr.sql:null:776c9f0a59593d039f88d25418ced38632c78025:create

create index halodb.idx_gom_collection_x_prd_cd_mr on
    halodb.gom_collection_x_prd (
        master_id,
        revision,
        entity_id
    );

