-- liquibase formatted sql
-- changeset HALODB:1764329175009 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mart_signal_productlist_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mart_signal_productlist_entity_id.sql:null:b51e955b296b7b964c7223224ab6f8487569763f:create

create index halodb.idx_mart_signal_productlist_entity_id on
    halodb.mart_signal_productlist (
        entity_id
    );

