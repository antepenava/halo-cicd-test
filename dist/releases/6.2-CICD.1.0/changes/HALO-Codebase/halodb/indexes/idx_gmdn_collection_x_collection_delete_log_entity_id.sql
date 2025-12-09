-- liquibase formatted sql
-- changeset HALODB:1764329104674 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gmdn_collection_x_collection_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gmdn_collection_x_collection_delete_log_entity_id.sql:null:7159203c8047356b2028020833985c6bd43a9185:create

create index halodb.idx_gmdn_collection_x_collection_delete_log_entity_id on
    halodb.gmdn_collection_x_collection_delete_log (
        entity_id
    );

