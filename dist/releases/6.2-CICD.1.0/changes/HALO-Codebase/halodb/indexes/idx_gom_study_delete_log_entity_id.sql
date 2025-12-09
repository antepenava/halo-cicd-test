-- liquibase formatted sql
-- changeset HALODB:1764329143299 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_study_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_study_delete_log_entity_id.sql:null:c494a9e110feaf0db87a7109c2ab1cd4fc7dcc4e:create

create index halodb.idx_gom_study_delete_log_entity_id on
    halodb.gom_study_delete_log (
        entity_id
    );

