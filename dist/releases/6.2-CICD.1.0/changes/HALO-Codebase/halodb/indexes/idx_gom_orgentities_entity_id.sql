-- liquibase formatted sql
-- changeset HALODB:1764329133914 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_orgentities_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_orgentities_entity_id.sql:null:94fe96bf0edb1877079c95cb06824cb4bb9e0420:create

create index halodb.idx_gom_orgentities_entity_id on
    halodb.gom_orgentities (
        entity_id
    );

