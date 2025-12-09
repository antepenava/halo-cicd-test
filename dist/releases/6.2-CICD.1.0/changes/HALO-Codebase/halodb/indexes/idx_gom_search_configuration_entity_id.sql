-- liquibase formatted sql
-- changeset HALODB:1764329142986 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_search_configuration_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_search_configuration_entity_id.sql:null:46a52d6673aef4558b53f498552803fe9dda921d:create

create index halodb.idx_gom_search_configuration_entity_id on
    halodb.gom_search_configuration (
        entity_id
    );

