-- liquibase formatted sql
-- changeset HALODB:1764329111277 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_collection_x_prd_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_collection_x_prd_entity_id.sql:null:5a240f0f7cb3f9fe972e2038b832aa6806159da4:create

create index halodb.idx_gom_collection_x_prd_entity_id on
    halodb.gom_collection_x_prd (
        entity_id
    );

