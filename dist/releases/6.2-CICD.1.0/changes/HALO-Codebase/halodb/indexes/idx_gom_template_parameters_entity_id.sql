-- liquibase formatted sql
-- changeset HALODB:1764329144166 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_template_parameters_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_template_parameters_entity_id.sql:null:69421aaeaf8dbd83cb0252f0d82abe59aa3fccbe:create

create index halodb.idx_gom_template_parameters_entity_id on
    halodb.gom_template_parameters (
        entity_id
    );

