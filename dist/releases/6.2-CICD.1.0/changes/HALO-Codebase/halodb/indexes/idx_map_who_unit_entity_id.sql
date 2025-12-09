-- liquibase formatted sql
-- changeset HALODB:1764329172922 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_map_who_unit_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_map_who_unit_entity_id.sql:null:56f633f75c33fd57b93bb1fc984c95f8ea532b6e:create

create index halodb.idx_map_who_unit_entity_id on
    halodb.map_who_unit (
        entity_id
    );

