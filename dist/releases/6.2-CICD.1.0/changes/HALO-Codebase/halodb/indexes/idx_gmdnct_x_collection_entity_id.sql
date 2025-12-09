-- liquibase formatted sql
-- changeset HALODB:1764329106902 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gmdnct_x_collection_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gmdnct_x_collection_entity_id.sql:null:a0c6e3e48908d18bb1afeff89f6a68846e241cea:create

create index halodb.idx_gmdnct_x_collection_entity_id on
    halodb.gmdnct_x_collection (
        entity_id
    );

