-- liquibase formatted sql
-- changeset HALODB:1764329146686 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_users_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_users_entity_id.sql:null:8b99933ac76aac404268686025657124c0066cff:create

create index halodb.idx_gom_users_entity_id on
    halodb.gom_users (
        entity_id
    );

