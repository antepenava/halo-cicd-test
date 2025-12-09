-- liquibase formatted sql
-- changeset HALODB:1764329144656 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_templates_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_templates_entity_id.sql:null:3c45096fc9b48bfd043f30392d35ca8ba4cb1f5c:create

create index halodb.idx_gom_templates_entity_id on
    halodb.gom_templates (
        entity_id
    );

