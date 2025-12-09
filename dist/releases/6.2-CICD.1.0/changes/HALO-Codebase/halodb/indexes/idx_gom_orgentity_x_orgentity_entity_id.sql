-- liquibase formatted sql
-- changeset HALODB:1764329134890 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_orgentity_x_orgentity_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_orgentity_x_orgentity_entity_id.sql:null:6d740e11d608b5c86da79886c0e6c0f91d71d5cd:create

create index halodb.idx_gom_orgentity_x_orgentity_entity_id on
    halodb.gom_orgentity_x_orgentity (
        entity_id
    );

