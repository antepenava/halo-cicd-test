-- liquibase formatted sql
-- changeset HALODB:1764329144029 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_template_parameters_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_template_parameters_delete_log_entity_id.sql:null:354b3bdf55f950068e98a13685dfd629f6d9ce68:create

create index halodb.idx_gom_template_parameters_delete_log_entity_id on
    halodb.gom_template_parameters_delete_log (
        entity_id
    );

