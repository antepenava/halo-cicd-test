-- liquibase formatted sql
-- changeset HALODB:1764329144524 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_templates_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_templates_delete_log_entity_id.sql:null:c7b45a332cb72360af969035289811fc7e5ce320:create

create index halodb.idx_gom_templates_delete_log_entity_id on
    halodb.gom_templates_delete_log (
        entity_id
    );

