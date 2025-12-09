-- liquibase formatted sql
-- changeset HALODB:1764329112767 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_data_load_templates_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_data_load_templates_entity_id.sql:null:6a77335d22b4bf4040bd3df0b20077435dc03d1b:create

create index halodb.idx_gom_data_load_templates_entity_id on
    halodb.gom_data_load_templates (
        entity_id
    );

