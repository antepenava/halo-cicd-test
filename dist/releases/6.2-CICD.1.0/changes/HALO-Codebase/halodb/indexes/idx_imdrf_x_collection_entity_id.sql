-- liquibase formatted sql
-- changeset HALODB:1764329171009 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_imdrf_x_collection_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_imdrf_x_collection_entity_id.sql:null:775048e0c1bccb2130f332b58170e7fdf1dbf61e:create

create index halodb.idx_imdrf_x_collection_entity_id on
    halodb.imdrf_x_collection (
        entity_id
    );

