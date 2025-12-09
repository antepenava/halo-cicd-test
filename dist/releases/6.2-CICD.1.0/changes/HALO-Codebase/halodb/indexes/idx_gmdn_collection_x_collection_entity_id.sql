-- liquibase formatted sql
-- changeset HALODB:1764329104801 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gmdn_collection_x_collection_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gmdn_collection_x_collection_entity_id.sql:null:f3476a87554b63de49fc16b72885ed71ae5338ac:create

create index halodb.idx_gmdn_collection_x_collection_entity_id on
    halodb.gmdn_collection_x_collection (
        entity_id
    );

