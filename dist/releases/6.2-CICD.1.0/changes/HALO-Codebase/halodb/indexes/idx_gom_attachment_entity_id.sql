-- liquibase formatted sql
-- changeset HALODB:1764329108922 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_attachment_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_attachment_entity_id.sql:null:558004a95b11a2dc87f59d3de13b32e1617fe058:create

create index halodb.idx_gom_attachment_entity_id on
    halodb.gom_attachment (
        entity_id
    );

