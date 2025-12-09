-- liquibase formatted sql
-- changeset HALODB:1764329106840 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gmdn_x_collection_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gmdn_x_collection_entity_id.sql:null:f5b3b5ba0fe083403241eeafb0e09e1e0eea4e6e:create

create index halodb.idx_gmdn_x_collection_entity_id on
    halodb.gmdn_x_collection (
        entity_id
    );

