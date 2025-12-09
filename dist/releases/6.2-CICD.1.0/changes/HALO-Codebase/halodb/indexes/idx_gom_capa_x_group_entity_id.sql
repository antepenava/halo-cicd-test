-- liquibase formatted sql
-- changeset HALODB:1764329109933 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_capa_x_group_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_capa_x_group_entity_id.sql:null:54d89dea146a07f48e8b5f6156380468962c0fe5:create

create index halodb.idx_gom_capa_x_group_entity_id on
    halodb.gom_capa_x_group (
        entity_id
    );

