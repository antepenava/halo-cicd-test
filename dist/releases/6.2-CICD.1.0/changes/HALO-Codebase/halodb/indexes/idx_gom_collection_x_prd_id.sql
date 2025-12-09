-- liquibase formatted sql
-- changeset HALODB:1764329112131 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_collection_x_prd_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_collection_x_prd_id.sql:null:a38432c81c203b24108ba968773d6eaa41d6d55f:create

create index halodb.idx_gom_collection_x_prd_id on
    halodb.gom_collection_x_prd_cd (
        gom_collection_x_prd_id
    );

